# sm-latex

[English version](README.md)

Una clase de LaTeX y un paquete de órdenes para traducciones anotadas: el texto,
su comentario, las citas en varias lenguas, las remisiones internas y los
índices. Los hice para mi traducción española del *Diálogo de Salomón y
Marcolfo*, y por eso la lengua por defecto es el español.

- `smbook.cls`: la clase. Parte de [memoir](https://ctan.org/pkg/memoir) y fija
  las lenguas, las fuentes, los títulos, los pies de página, la bibliografía, los
  índices y los enlaces.
- `smmacros.sty`: las órdenes del texto y del comentario. La clase lo carga.
- `example/`: un documento breve que usa la mayoría de ellas.

## Requisitos

- LuaLaTeX, con una versión reciente de TeX Live (está probado con TeX Live
  2026), y `biber`.
- Las fuentes Libertinus Serif (viene con TeX Live) y
  [JetBrainsMonoNL Nerd Font Mono](https://www.nerdfonts.com/font-downloads), en
  el archivo “JetBrainsMono”. La clase carga la segunda por el nombre de sus
  archivos (`JetBrainsMonoNLNerdFontMono-Regular.ttf` y los de negrita, cursiva y
  negrita cursiva), así que deben estar instalados.

## Instalación

```sh
git clone https://github.com/nivaca/sm-latex.git "$(kpsewhich -var-value TEXMFHOME)/tex/latex/sm-latex"
```

También basta poner `smbook.cls` y `smmacros.sty` junto al documento.

## Uso

```latex
\def\SMVersion{1.0.0}
\documentclass{smbook}
\begin{document}
...
\end{document}
```

`\SMVersion` es la versión que aparece al pie, y hay que definirla. La
bibliografía se lee siempre de un archivo llamado `BibTradSM.bib`. El cuerpo es
de 12 puntos y el papel, carta. Para una versión sin colores, cámbiese
`\smcolortrue` por `\smcolorfalse` en la clase.

```sh
cd example
latexmk -lualatex example.tex
```

## Órdenes

| Orden | Qué hace |
|---|---|
| `\MyQ{lengua}{etiqueta}{texto}` | Una cita en la línea: entre comillas si está en español, en cursiva si no (el griego queda en redonda). La lengua es un nombre de babel; vacía, el español. |
| `\MyC{lengua}{etiqueta}{original}{traducción}{referencia}` | Una cita con su traducción y su referencia. La lengua no puede faltar; las dos últimas, sí. |
| `\smlabel{etiqueta}` | Una etiqueta a la que puede llegar un enlace. |
| `\smparnum{n}`, `\linum{n}`, `\linumcom{n}` | Número del párrafo, al margen; de la línea, en el texto; y de la línea en el comentario. |
| `\smparag{n}{etiqueta}` | Empieza un párrafo con su número y su etiqueta. |
| `\smnoteparnum{n}` | Número del párrafo en las notas, en el margen izquierdo. |
| `\lexquote{palabra}`, `\lexquote*{palabra}` | Un lexema en versalitas; con asterisco, también en su índice. |
| `\Title{índice}{título}`, `\Title*` | Un título en cursiva, o en redonda con asterisco, y en el índice de títulos. |
| `\MS{índice}{sigla}`, `\ED{índice}{sigla}` | Un manuscrito y una edición, en sus índices. |
| `\Nombre{nombre}` | Un nombre. Por ahora solo lo marca. |
| `\citeabbr[páginas]{clave}`, `\citeabbr*` | Una referencia por su título abreviado; con asterisco, entre paréntesis. |
| `\VulgCit{id}{texto}` | Un pasaje de la Vulgata, con enlace a la SCTA. |
| `\LinkSM{texto}` | Una remisión a la propia edición, en su color. |
| `\textcsc{texto}` | Versalitas completas. |
| `\absep`, `\elipsis`, `\caesura` | El punto entre dos partes de una nota, una omisión […] y la cesura de un verso. |
| `indentedpar` | Un entorno para citas más largas. |

Los índices son `names` (nombres), `titles` (títulos), `lex` (lexemas), `ms`
(manuscritos) y `ed` (ediciones).

## Un problema conocido

Con la versión de biblatex-chicago de TeX Live 2026 aparece un espacio ancho ante
cada cita en español. La falla no está en estos archivos: a las líneas 23, 24 y
28 de `cms-spanish.lbx` les falta el `%` final. Para evitarlo, cópiese ese archivo
junto al documento y añádanse los tres signos.

## Desarrollo

`tools/check.sh` compila la muestra en una carpeta temporal y revisa el
resultado. Los cambios de cada versión están en
[CHANGELOG_es.md](CHANGELOG_es.md), y la descripción del proyecto, en
[docs/DESCRIPCIÓN_es.md](docs/DESCRIPCIÓN_es.md).

El código de cada versión se guarda también en Zenodo, firmado:
[10.5281/zenodo.25817515](https://doi.org/10.5281/zenodo.25817515) (este DOI lleva
siempre a la versión más nueva).

## Licencia

Copyright (C) 2023-2026 Nicolas Vaughan <nicolasvaughan@proton.me>

Este programa es software libre: puede redistribuirse y modificarse según los
términos de la Licencia Pública General de GNU, publicada por la Free Software
Foundation, en su versión 3 o (a elección de cada cual) cualquier versión
posterior (GPL-3.0-or-later). No tiene garantía alguna. El texto completo está
en [LICENSE](LICENSE). La licencia que nombra el pie de página (CC BY-NC-SA) es
la de mi traducción, no la de estos archivos; para cambiarla, redefínase
`\CCURL`.
