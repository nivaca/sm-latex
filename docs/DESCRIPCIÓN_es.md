# sm-latex 1.1.0: descripción

## Análisis

sm-latex es una clase de LaTeX con un paquete de órdenes para componer
traducciones anotadas. Nació de una necesidad concreta: la traducción española
del *Diálogo de Salomón y Marcolfo*, escrita en TEI, que unas hojas de estilo
XSLT convierten en LaTeX. El libro tiene un texto numerado por párrafos y
líneas, y un comentario que cita en latín, griego, galés, inglés medio e
italiano, remite de una nota a otra y alimenta cinco índices.

De ahí los requisitos: que cada cita se componga y divida según su lengua, que
una remisión llegue a la palabra exacta, y que el documento generado sea sencillo
de escribir para la hoja de estilo.

## Diseño

Son dos archivos. `smbook.cls` decide el aspecto (lenguas, fuentes, títulos,
pies, bibliografía, índices, enlaces) y `smmacros.sty` contiene las órdenes que
aparecen en el texto. La clase carga el paquete, de modo que un documento solo
necesita `\documentclass{smbook}`. Las opciones (versión, archivo de bibliografía,
colores, cuerpo, borrador) tienen valores por defecto, y las que la clase no
conoce pasan a memoir.

Las órdenes reciben la lengua y la etiqueta como argumentos, aunque vayan vacías:
así la hoja de estilo escribe siempre la misma forma. La bibliografía se
llama `BibTradSM.bib` si no se dice otra cosa, porque la clase se hizo para un
solo libro.

## Implementación

Está escrita en LaTeX, para LuaLaTeX, sobre la clase memoir. Usa babel para las
lenguas, fontspec, microtype, csquotes, biblatex-chicago con biber, zref e
hyperref. Son unas 630 líneas.

### Opciones

Se declaran con `\DeclareKeys`, del propio LaTeX, sin otro paquete.

### Citas

`\MyQ` y `\MyC` abren un entorno `otherlanguage*` y eligen la forma: comillas en
español, redonda en griego y cursiva en lo demás.

### Etiquetas

`\smlabel` crea un blanco propio antes de la etiqueta. Con `\label` solo, el
enlace llevaría al comienzo de la sección.

### Portadas de parte

Se componen con las órdenes que memoir da para ello, sin redefinir las internas.

### Licencia al pie

El pie de cada página nombra la GPL, versión 3 o posterior, con un enlace a su
texto. Si el documento lleva otra licencia, basta con redefinir `\CCURL`.

### Fuentes

El texto va en Libertinus Serif. La letra de máquina se carga por el nombre de
sus archivos, porque LuaLaTeX no la halla por el nombre de la familia.

## Validación

`tools/check.sh` compila en una carpeta temporal la muestra y un documento que
prueba las opciones y `\lexquote*`, y busca caracteres
que falten en la fuente, remisiones sin blanco, las cuatro formas de la letra de
máquina, el tamaño del papel y ocho fragmentos de texto en el PDF, entre ellos la licencia del pie. Las portadas
de parte se compararon, imagen por imagen, con las de la versión anterior, sin
una sola diferencia, y se compilaron 52 páginas de la traducción sin errores.

## Plataforma

Funciona donde haya LuaLaTeX y biber: Linux, macOS o Windows, con una versión
reciente de TeX Live. Se ha probado en Linux con TeX Live 2026. Necesita las
fuentes Libertinus Serif y JetBrainsMonoNL Nerd Font Mono. No usa internet.

## Ambiente

Fue desarrollado en Fedora con Emacs. El código y las versiones publicadas están
en https://github.com/nivaca/sm-latex, y el código de cada versión, también en
Zenodo (https://doi.org/10.5281/zenodo.25817515). Se instala copiando los dos archivos en el
árbol personal de TeX (`TEXMFHOME`) o junto al documento, y la muestra se compila
con `latexmk -lualatex example.tex`. No guarda ajustes fuera de la propia clase.
La licencia es la GPL, versión 3 o posterior; el autor, Nicolas Vaughan
(nicolasvaughan@proton.me).
