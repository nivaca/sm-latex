How sm-latex was made
=====================

sm-latex is a LaTeX class, `smbook.cls`, and a package of macros,
`smmacros.sty`, for annotated translations. I, Nicolas Vaughan, made them from
2023 on for my Spanish translation of the *Dialogue of Solomon and Marcolf*,
whose LaTeX comes from TEI files by means of XSLT. Here I explain how it was
made, in 6 stages.

It is free software, under the GNU General Public License, version 3 or later.
The class is built on memoir, and loads babel, fontspec, microtype, csquotes,
biblatex-chicago, zref, hyperref, lua-widow-control and others of TeX Live, each
one under its own free licence (most of them, the LPPL). None is included here.

Nicolas Vaughan is Associate Professor of Literature at the School of Arts and
Humanities of the Universidad de los Andes, Bogotá, Colombia.

1. A preamble and its macros
----------------------------

The first version, of June 2023, was two files to be read with `\input`:
`smpreamble.tex`, with the packages and the settings of the page, and
`smmacros.tex`, with the macros of the text. The most used ones were there
already: `\MyQ`, for a quotation in any language, and `\MyC`, for one with its
translation and reference.

2. Labels
---------

In July 2023 I added `\smlabel`. The commentary points to words in the middle of
a paragraph, and an ordinary `\label` takes the reader to the start of the
section. `\smlabel` makes a target for the link in the place where it stands.

3. A class and a package
------------------------

A few days later the preamble became the class `smbook.cls`, and the macros the
package `smmacros.sty`. The documents that the XSLT writes need since then only
the line `\documentclass{smbook}`.

4. Fonts
--------

In October 2024 I changed EB Garamond for Libertinus Serif, which has the Greek
too, and gave the names of the fonts without spaces, as LuaLaTeX finds them.
In December 2026 the typewriter font, JetBrainsMonoNL, was not found any more on
one of my computers, where only its Nerd Font variant was installed. The class
uses now this variant, by the names of its files.

5. A version to publish
-----------------------

For version 1.0.0 I took out a copy of the command `\@part` of memoir, with
a few changes of mine. The same page can be made with the commands that
memoir offers for it, and the result is equal to the last pixel. I added the
example, the check, the documentation and the licence. The source of each
version goes also to Zenodo, which gives it a DOI, with the tool of my other
programs (`tools/zenodo.py`).

6. One licence
--------------

The footer of the pages named the licence of my translation, CC BY-NC-SA, while
the class was under the GPL. When I set the Latin edition of the *Dialogue* with
the class too, I decided to put everything, texts and programs, under the GPL,
version 3 or later. Version 1.0.1 prints this licence in the footer. A document
with another licence redefines `\CCURL`.

Testing
-------

There is one script, `tools/check.sh`. It compiles the example with LuaLaTeX and
biber in a temporary folder, and looks in the log and the PDF for what usually
fails: characters that are not in the font, references without target, the four
shapes of the typewriter font, the size of the paper and eight pieces of text,
the licence of the footer among them.
The part page was compared with the former one, image by image, and 52 pages of
the translation were compiled with the new class without errors. The class and
the macros are 2 files, of some 660 lines. The tool for Zenodo brings its own 28
tests.
