#!/usr/bin/env bash
# Compila la muestra con la clase de esta carpeta y revisa el resultado.
# Uso: tools/check.sh
set -euo pipefail
root=$(cd "$(dirname "$0")/.." && pwd)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

# Work on copies: nothing is written in the repository.
cp "$root"/smbook.cls "$root"/smmacros.sty "$root"/example/* "$work"
cd "$work"
latexmk -lualatex -interaction=nonstopmode -halt-on-error example.tex >out.txt 2>&1 ||
  { grep -A5 '^!' example.log || tail -20 out.txt; exit 1; }

fail=0
bad() { echo "FAIL: $1"; fail=1; }

# Avisos que delatan una fuente, una cita o una remisión sin resolver
grep -q 'Missing character' example.log && bad "a character is not in the font"
grep -q 'undefined' <(grep 'LaTeX Warning' example.log) && bad "undefined reference or citation"

# The four shapes of the typewriter font
for shape in Regular Bold Italic BoldItalic; do
  grep -q "JetBrainsMonoNLNFM-$shape " <(pdffonts example.pdf) || bad "typewriter font: $shape"
done

# Letter paper
grep -q '612 x 792' <(pdfinfo example.pdf) || bad "the page is not letter size"

# Texto de cada orden que debe verse en el PDF
text=$(pdftotext example.pdf - | tr -s '[:space:]' ' ')
for words in 'PRIMERA PARTE' 'Prólogo' 'cum staret' '‘todos los tiempos' 'λόγος' 'Benary' '[…]' 'GPL-3.0-or-later'; do
  grep -qiF -- "$words" <<<"$text" || bad "not in the PDF: $words"
done

((fail)) && exit 1
echo "OK: $(pdfinfo example.pdf | awk '/^Pages/ {print $2}') pages, no errors"
