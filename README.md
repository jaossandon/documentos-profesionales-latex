# Documentos profesionales en LaTeX

Repositorio de documentos escritos en LaTeX: material docente (presentaciones, guías y libros por tema) construido sobre un estilo propio, modular y reutilizable. Todo el código compila con `latexmk` y cada PDF está publicado junto a su fuente.

## Qué muestra este repositorio

| Técnica | Dónde se ve |
|---|---|
| Paquete LaTeX propio (`.sty`): colores, cajas pedagógicas, estilos de gráficos y comandos | [`estilo/profejorge.sty`](estilo/profejorge.sty) |
| Tema Beamer propio: título con objetivo de la clase y pie de página configurables | [`estilo/beamerthemeprofejorge.sty`](estilo/beamerthemeprofejorge.sty) |
| Gráficos vectoriales con TikZ y pgfplots | presentaciones de `material-docente/` |
| Cajas con `tcolorbox` (definición, ejemplo resuelto, error común, pruébalo tú) | presentaciones de `material-docente/` |
| Animación por capas en Beamer (`\uncover`, `\only`, overlays) | presentaciones de `material-docente/` |
| Compilación reproducible con `latexmk`: configuración única para todo el repo y auxiliares separados en `build/` | [`latexmkrc`](latexmkrc) |
| Integración continua con GitHub Actions: cada push compila todos los documentos y publica los PDF | [`.github/workflows/compilar.yml`](.github/workflows/compilar.yml) |

## Material docente

Ordenado por área y tema. Dentro de cada tema, los documentos se separan por tipo (`presentaciones/`, `guias/`, `libro/capitulos/`) y comparten el número de clase.

### Matemática · Cálculo diferencial

| Clase | Tema | Presentación |
|---|---|---|
| 01 | ¿Qué es un límite? Idea intuitiva, límites laterales y definición formal $\varepsilon$-$\delta$ | [PDF](material-docente/matematica/calculo-diferencial/presentaciones/01-limite.pdf) · [código](material-docente/matematica/calculo-diferencial/presentaciones/01-limite.tex) |

## Estructura

```text
documentos-profesionales-latex/
├── .github/workflows/         compilación automática en cada push
├── latexmkrc                  configuración de compilación del repo
├── estilo/                    paquetes y tema propios + logo
│   ├── profejorge.sty
│   ├── beamerthemeprofejorge.sty
│   └── logoprofejorge.png
└── material-docente/
    └── <area>/<tema>/
        ├── presentaciones/    NN-nombre.tex + PDF
        ├── guias/             NN-nombre.tex + PDF
        ├── libro/             libro.tex + capitulos/NN-nombre.tex
        └── figuras/NN-nombre/
```

## Cómo compilar

Requisitos: una distribución LaTeX (TeX Live, TinyTeX o MiKTeX) con `latexmk`.

Desde la carpeta del documento:

```bash
latexmk -r <ruta-al-repo>/latexmkrc 01-limite.tex
```

El `latexmkrc` busca la carpeta `estilo/` hacia arriba, así cualquier documento del repo encuentra los paquetes propios sin copiar preámbulos. En VS Code, la extensión LaTeX Workshop usa la misma configuración (`.vscode/settings.json`).

## Autor

Jorge Álvarez Ossandón · [github.com/jaossandon](https://github.com/jaossandon)