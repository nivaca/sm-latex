# Registro de cambios

Los cambios notables de sm-latex. Los paquetes están en las
[versiones publicadas en GitHub](https://github.com/nivaca/sm-latex/releases).

## 1.0.1 — 2026-12-31

- Cada versión se deposita también en Zenodo, con un DOI (`tools/zenodo.py`, el
  último paso de `tools/release.sh`). La primera es la 1.0.0:
  10.5281/zenodo.25817515.
- El pie de página nombra la GPL-3.0-or-later en vez de CC BY-NC-SA 4.0
  (`\CCURL` en `smbook.cls`), y `tools/check.sh` lo comprueba.

## 1.0.0 — 2026-12-30

Primera versión: la clase `smbook.cls` y las órdenes de `smmacros.sty`, en uso
desde 2023.

- La letra de máquina es ahora JetBrainsMonoNL Nerd Font Mono, cargada por el
  nombre de sus archivos, con sus cuatro formas.
- La página de `\part` se compone con las órdenes de memoir, sin redefinir
  `\@part`, y se ve igual. También `\part*` va ahora en versalitas.
- `example/` y `tools/check.sh`, que la compila y revisa el PDF.
- READMEs, registros de cambios y documentos de descripción; GPL-3.0-or-later.
