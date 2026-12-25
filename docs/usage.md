# Using the templates

## Entry points and commands

| Template | Entry point | Edit metadata and content |
| :--- | :--- | :--- |
| Academic report | [`report/main.tex`](../report/main.tex) | [`report/metadata.tex`](../report/metadata.tex), [`report/sections/`](../report/sections) |
| Classical Beamer (`UTCClassical`) | [`slides/main-classical.tex`](../slides/main-classical.tex) | [`slides/metadata.tex`](../slides/metadata.tex), [`slides/frames.tex`](../slides/frames.tex) |
| Mathematical Seminar (`UTCSeminar`) | [`slides/main-seminar.tex`](../slides/main-seminar.tex) | [`slides/metadata.tex`](../slides/metadata.tex), [`slides/frames.tex`](../slides/frames.tex) |
| Applied / Engineering (`UTCApplied`) | [`slides/main-applied.tex`](../slides/main-applied.tex) | [`slides/metadata.tex`](../slides/metadata.tex), [`slides/frames.tex`](../slides/frames.tex) |

| Command | What it does |
| :--- | :--- |
| `make` | Build the report and the three slide decks |
| `make report` | Build the report only |
| `make slides-classical`, `make slides-seminar`, `make slides-applied` | Build one deck |
| `make check` | Build everything and fail on warnings or overfull boxes |
| `make previews` | Refresh the PDFs in `docs/pdf/` and the pictures in `docs/previews/` |
| `make clean` | Remove the build folders |

## Build checks

The documents build with plain `pdflatex`, without `--shell-escape`. `make check` fails on overfull boxes and undefined references.

## Report options

`utcreport.cls` writes in French or English, has `compact` and `monochrome` options, and sets theorems, algorithms, `pgfplots` charts, `booktabs` tables and UTF-8 code listings. The three slide themes share [`slides/frames.tex`](../slides/frames.tex), so switching style means building another entry point.

## Partner logo

Add an optional partner or company logo with `\utcsetup{partnerlogo={...}}` in the report, or `\UTCsetpartnerlogo{...}` in the slides. For the UTC logo and its terms, see the [README](../README.md#utc-logo).

## More slide previews

| Applied: title slide | Applied: convergence plot |
| :---: | :---: |
| <a href="pdf/slides-applied.pdf"><img src="previews/slides-applied-cover.png" width="360" alt="Applied title slide with a yellow rule"></a> | <a href="pdf/slides-applied.pdf"><img src="previews/slides-applied-plot.png" width="360" alt="Applied slide with a results table and a log-log convergence chart"></a> |
