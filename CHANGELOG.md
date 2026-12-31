# Changelog

All notable changes to sm-latex. The packages are in the
[releases on GitHub](https://github.com/nivaca/sm-latex/releases).

## 1.1.0 — 2026-12-31

- **`\lexquote*` no longer loses text.** It ate the character after it: a comma
  or a parenthesis disappeared, and of two lexemes together the second one lost
  its small capitals and its index entry. All the versions before had this fault.
- The class has real options: `version`, `bibfile`, `color`, `draft`, the sizes
  from `10pt` to `14pt`, `oneside`; the others go to memoir. Before, all of them
  were ignored without a warning. The defaults are the same as before.
- `\SMVersion` is not compulsory any more; without a version, the footer shows
  only the page and the licence.
- Taken out: `xparse`, now part of LaTeX, and `ifdraft`; the second load of
  `lua-widow-control`; and the lines that tried to turn off the hyphenation,
  which babel turned on again. The pages come out the same.
- `tests/options.tex`, compiled by `tools/check.sh` together with the example.

## 1.0.1 — 2026-12-31

- Each version is also deposited on Zenodo, with a DOI (`tools/zenodo.py`, the
  last step of `tools/release.sh`). The first one there is 1.0.0:
  10.5281/zenodo.25817515.
- The footer of the pages names the GPL-3.0-or-later instead of CC BY-NC-SA
  4.0 (`\CCURL` in `smbook.cls`), and `tools/check.sh` checks it.

## 1.0.0 — 2026-12-30

First version: the class `smbook.cls` and the macros of `smmacros.sty`, in use
since 2023.

- The typewriter font is now JetBrainsMonoNL Nerd Font Mono, loaded by the names
  of its files, with its four shapes.
- The page of `\part` is made with the commands of memoir, without redefining
  `\@part`; it looks the same. `\part*` is now in small capitals too.
- `example/` and `tools/check.sh`, which compiles it and checks the PDF.
- READMEs, changelogs and description documents; GPL-3.0-or-later.
