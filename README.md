<div align="center">

# 🎓 UTC LaTeX Templates

**Content-first academic report and mathematical Beamer templates for UTC students and researchers.**

[![CI](https://github.com/jonathan-is-working/utc-latex-template/actions/workflows/ci.yml/badge.svg)](https://github.com/jonathan-is-working/utc-latex-template/actions/workflows/ci.yml)
[![LaTeX: pdfLaTeX](https://img.shields.io/badge/LaTeX-pdfLaTeX-008080)](#install)
[![License: MIT or Apache-2.0](https://img.shields.io/badge/license-MIT%20%2F%20Apache--2.0-blue)](#license)

One paper-like report class and three Beamer themes, in plain LaTeX,
for reports, project defenses and mathematical seminars.

<a href="docs/pdf/slides-applied.pdf"><img src="docs/previews/slides-applied.png" width="720" alt="UTCApplied slide with a yellow rule under the title, a definition and a boxed theorem"></a>

</div>

## Features

- **Write once, present three ways.** The Applied, Classical and Seminar themes share the same [`slides/frames.tex`](slides/frames.tex), so switching style means building another entry point.
- **A report that looks like a paper.** `utcreport.cls` writes in French or English, has `compact` and `monochrome` options, and sets theorems, algorithms, `pgfplots` charts, `booktabs` tables and UTF-8 code listings.
- **UTC colors built in.** The official palette is included, and your local UTC logo appears on the covers as soon as you add it.
- **Plain `pdflatex`, local or on Overleaf.** No `--shell-escape`, and `make check` fails on overfull boxes and undefined references.

## Install

You need TeX Live (`pdflatex`, `bibtex`), `latexmk`, GNU Make and `poppler-utils`. On Debian or Ubuntu:

```sh
sudo apt-get install make latexmk lmodern poppler-utils \
  texlive-fonts-recommended texlive-lang-french texlive-latex-extra \
  texlive-pictures texlive-science
```

Then build and check all four documents:

```sh
git clone https://github.com/jonathan-is-working/utc-latex-template.git
cd utc-latex-template
make check
```

It ends with `All documents compiled cleanly.` The PDFs are in `report/build/` and `slides/build/`.

**Overleaf:** zip `report/` or `slides/`, upload it as a new project, and select **pdfLaTeX**.

## Use the templates

| Template | Entry point | Edit metadata and content |
| :--- | :--- | :--- |
| Academic report | [`report/main.tex`](report/main.tex) | [`report/metadata.tex`](report/metadata.tex), [`report/sections/`](report/sections) |
| Classical Beamer (`UTCClassical`) | [`slides/main-classical.tex`](slides/main-classical.tex) | [`slides/metadata.tex`](slides/metadata.tex), [`slides/frames.tex`](slides/frames.tex) |
| Mathematical Seminar (`UTCSeminar`) | [`slides/main-seminar.tex`](slides/main-seminar.tex) | [`slides/metadata.tex`](slides/metadata.tex), [`slides/frames.tex`](slides/frames.tex) |
| Applied / Engineering (`UTCApplied`) | [`slides/main-applied.tex`](slides/main-applied.tex) | [`slides/metadata.tex`](slides/metadata.tex), [`slides/frames.tex`](slides/frames.tex) |

| Command | What it does |
| :--- | :--- |
| `make` | Build the report and the three slide decks |
| `make report` | Build the report only |
| `make slides-classical`, `make slides-seminar`, `make slides-applied` | Build one deck |
| `make check` | Build everything and fail on warnings or overfull boxes |
| `make previews` | Refresh the PDFs in `docs/pdf/` and the pictures in `docs/previews/` |
| `make clean` | Remove the build folders |

## See the output

Full PDFs: [report](docs/pdf/report.pdf), [Applied](docs/pdf/slides-applied.pdf), [Classical](docs/pdf/slides-classical.pdf) and [Seminar](docs/pdf/slides-seminar.pdf).

| Report cover | Report: mathematics | Report: figures, tables and code |
| :---: | :---: | :---: |
| <a href="docs/pdf/report.pdf"><img src="docs/previews/report-cover.png" width="240" alt="Report cover with the title between two yellow rules"></a> | <a href="docs/pdf/report.pdf"><img src="docs/previews/report-math.png" width="240" alt="Report page with section rules, a definition, a theorem and a proof"></a> | <a href="docs/pdf/report.pdf"><img src="docs/previews/report-results.png" width="240" alt="Report page with a diagram, a chart, a table, an algorithm and a Python listing"></a> |

| Applied: title slide | Applied: convergence plot |
| :---: | :---: |
| <a href="docs/pdf/slides-applied.pdf"><img src="docs/previews/slides-applied-cover.png" width="360" alt="Applied title slide with a yellow rule"></a> | <a href="docs/pdf/slides-applied.pdf"><img src="docs/previews/slides-applied-plot.png" width="360" alt="Applied slide with a results table and a log-log convergence chart"></a> |

## UTC logo

The official UTC logo is omitted from this public repository in accordance with [UTC logo terms](https://www.utc.fr/mentions-legales/). If you have permission to use it (for example as a UTC student or staff member), drop `logo_UTC.pdf` from [Graphismes-UTC](https://gitlab.utc.fr/LaTeX-UTC/Graphismes-UTC) into:

- `report/branding/logo_UTC.pdf` (report cover)
- `slides/branding/logo_UTC.pdf` (slide cover only)

Both templates load it automatically (`branding/` is gitignored). Add an optional partner or company logo with `\utcsetup{partnerlogo={...}}` in the report, or `\UTCsetpartnerlogo{...}` in the slides.

## Contributing

Issues and pull requests are welcome. [CONTRIBUTING.md](CONTRIBUTING.md) has the checks to run and the guidelines.

## License

[MIT](LICENSE-MIT) or [Apache-2.0](LICENSE-APACHE), at your option. The distributed PDF examples embed subsets of TeX Live fonts ([Latin Modern](https://ctan.org/pkg/lm), [AMS fonts](https://ctan.org/pkg/amsfonts)).
