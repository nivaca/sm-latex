# Changelog

All notable changes to sm-latex. The packages are in the
[releases on GitHub](https://github.com/nivaca/sm-latex/releases).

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
