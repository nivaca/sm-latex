#!/usr/bin/env bash
# Prepara y publica una versión: revisa, empaqueta, firma, etiqueta y sube.
# Uso: tools/release.sh 1.0.0 [--publish]   (sin --publish no sale nada)
set -euo pipefail
cd "$(dirname "$0")/.."
version=${1:?version}
publish=${2:-}
name=sm-latex
key=81870643CA221AF90C30554EBE6832CD35994948
pub=packaging/RPM-GPG-KEY-$name
out=build/release

step() { echo "==> $*"; }
die() { echo "ERROR: $*" >&2; exit 1; }

step "Check version $version"
[ -z "$(git status --porcelain)" ] || die "there are uncommitted changes"
for f in smbook.cls smmacros.sty; do
  grep -q "v$version " "$f" || die "$f has another version"
done
for f in CHANGELOG.md CHANGELOG_es.md; do
  grep -q "^## $version — " "$f" || die "$f has no entry for $version"
done
git rev-parse -q --verify "refs/tags/v$version" >/dev/null && die "tag v$version exists"

# Sin token de Zenodo fallaría al final, con la versión ya en GitHub.
[ "$publish" != --publish ] || python3 tools/zenodo.py check-token

step "Compile the example"
tools/check.sh

step "Make and sign the files"
rm -rf "$out" && mkdir -p "$out" dist
zip=$name-$version.zip
git archive --format=zip --prefix="$name-$version/" -o "$out/$zip" HEAD
cp "$pub" "$out/"
(cd "$out" && sha256sum "$zip" >SHA256SUMS)
for f in "$zip" SHA256SUMS; do
  gpg --batch --yes --local-user "$key" --armor --detach-sign "$out/$f"
done

step "Verify with the public key only"
home=$(mktemp -d)
trap 'gpgconf --homedir "$home" --kill all 2>/dev/null; rm -rf "$home"' EXIT
gpg --homedir "$home" --batch --quiet --import "$out/${pub##*/}"
for f in "$zip" SHA256SUMS; do
  gpg --homedir "$home" --batch --trust-model always --verify "$out/$f.asc" "$out/$f"
done
(cd "$out" && sha256sum -c SHA256SUMS)

# En dist/ queda solo el ZIP más reciente.
rm -f dist/$name-*.zip
cp "$out/$zip" dist/

[ "$publish" = --publish ] || { echo "Ready in $out; nothing published"; exit 0; }

step "Tag and push"
git tag --sign --local-user "$key" -m "$name $version" "v$version"
git tag --verify "v$version"
# Collected before the push, so that a bad signature stops everything.
python3 tools/zenodo.py collect --tag "v$version"
git push origin main "v$version"

step "GitHub release"
# The notes are the entry of this version in the changelog.
awk -v v="## $version — " 'index($0, v) == 1 {p = 1; next} /^## / {p = 0} p' CHANGELOG.md >build/notes.md
gh release create "v$version" --repo "nivaca/$name" --title "$name $version" \
  --notes-file build/notes.md "$out"/*

step "Zenodo"
python3 tools/zenodo.py upload --publish
rm -rf build/zenodo
