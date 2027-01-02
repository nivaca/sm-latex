# sm-latex

[Versión en español](README_es.md)

A LaTeX class and a package of macros for annotated translations: the text,
its commentary, quotations in several languages, internal references and
indexes. I made them for my Spanish translation of the *Dialogue of Solomon and
Marcolf*, and they set its text in Spanish by default.

- `smbook.cls`: the class. It is based on
  [memoir](https://ctan.org/pkg/memoir) and sets the languages, fonts, headings,
  footers, bibliography, indexes and links.
- `smmacros.sty`: the macros of the text and the commentary. The class loads it.
- `example/`: a short document that uses most of them.

## Requirements

- LuaLaTeX, with a recent TeX Live (it was tested with TeX Live 2026), and
  `biber`.
- The fonts Libertinus Serif (it comes with TeX Live) and
  [JetBrainsMonoNL Nerd Font Mono](https://www.nerdfonts.com/font-downloads), in
  the archive “JetBrainsMono”. The class loads the second one by the names of
  its files (`JetBrainsMonoNLNerdFontMono-Regular.ttf`, and the bold, italic and
  bold italic ones), so these must be installed.

## Installation

```sh
git clone https://github.com/nivaca/sm-latex.git "$(kpsewhich -var-value TEXMFHOME)/tex/latex/sm-latex"
```

Or put `smbook.cls` and `smmacros.sty` next to the document.

## Use

```latex
\documentclass[version=1.1.0]{smbook}
\begin{document}
...
\end{document}
```

Options of the class:

| Option | Default | What it does |
|---|---|---|
| `version=...` | none | The version that the footer shows. `\def\SMVersion{...}` before the class does the same. |
| `bibfile=...` | `BibTradSM.bib` | The file of the bibliography. |
| `color=false` | `true` | Prints without colours. Inside the document, `\smcolorfalse` and `\smcolortrue` switch them for a part of the text. |
| `10pt`, `11pt`, `12pt`, `14pt` | `12pt` | Size of the type. |
| `oneside`, `twoside` | `twoside` | Equal pages, or left and right ones. |
| `draft` | `final` | Shows the labels, the language of each quotation and the lines that are too long. |

Any other option goes to memoir: `a4paper`, for example, instead of the letter
paper.

```sh
cd example
latexmk -lualatex example.tex
```

## Macros

| Macro | What it does |
|---|---|
| `\MyQ{language}{label}{text}` | A quotation in the line: between quotation marks if it is in Spanish, in italics if not (Greek stays upright). The language is a name of babel; if it is empty, Spanish. |
| `\MyC{language}{label}{original}{translation}{reference}` | A quotation with its translation and reference. The language cannot be empty; the last two can. |
| `\smlabel{label}` | A label that a link can reach. |
| `\smparnum{n}`, `\linum{n}`, `\linumcom{n}` | Number of the paragraph, in the margin; of the line, in the text; and of the line in the commentary. |
| `\smparag{n}{label}` | Starts a paragraph with its number and label. |
| `\smnoteparnum{n}` | Number of the paragraph in the notes, in the left margin. |
| `\lexquote{word}`, `\lexquote*{word}` | A lexeme in small capitals; with the star, also in its index. |
| `\Title{index}{title}`, `\Title*` | A title in italics, or upright with the star, and in the index of titles. |
| `\MS{index}{siglum}`, `\ED{index}{siglum}` | A manuscript and an edition, in their indexes. |
| `\Nombre{name}` | A name. It only marks it, for now. |
| `\citeabbr[pages]{key}`, `\citeabbr*` | A reference by its short title; in parentheses with the star. |
| `\VulgCit{id}{text}` | A passage of the Vulgate, linked to the SCTA. |
| `\LinkSM{text}` | A reference to the edition itself, in its own colour. |
| `\textcsc{text}` | Full small capitals. |
| `\absep`, `\elipsis`, `\caesura` | The bullet between two parts of a note, an omission […] and the caesura of a verse. |
| `indentedpar` | An environment for longer quotations. |

The indexes are `names`, `titles`, `lex` (lexemes), `ms` (manuscripts) and `ed`
(editions).

## A known problem

With the version of biblatex-chicago in TeX Live 2026, a wide space appears
before each Spanish quotation. It is not a fault of these files: lines 23, 24 and
28 of `cms-spanish.lbx` lack the final `%`. To avoid it, copy that file next to
the document and add the three signs.

## Development

`tools/check.sh` compiles the example in a temporary folder and checks the
result. The changes of each version are in [CHANGELOG.md](CHANGELOG.md), and
[docs/DESCRIPTION.md](docs/DESCRIPTION.md) tells how the class was made.

The source of each version is also kept on Zenodo, signed:
[10.5281/zenodo.25817515](https://doi.org/10.5281/zenodo.25817515) (this DOI always
leads to the newest version).

## License

Copyright (C) 2023-2026 Nicolas Vaughan <nicolasvaughan@proton.me>

This program is free software: you can redistribute it and/or modify it under
the terms of the GNU General Public License as published by the Free Software
Foundation, either version 3 of the License, or (at your option) any later
version (GPL-3.0-or-later). It comes without any warranty. The full text is in
[LICENSE](LICENSE). The footer of the pages names this
same licence; if your text has another one, redefine `\CCURL`.
