<div align="center">

# 🎓 UTC LaTeX Templates

**Hand in a UTC report that reads like a paper, with slides to match.**

[![CI](https://github.com/jonathan-is-working/utc-latex-template/actions/workflows/ci.yml/badge.svg)](https://github.com/jonathan-is-working/utc-latex-template/actions/workflows/ci.yml)
[![LaTeX: pdfLaTeX](https://img.shields.io/badge/LaTeX-pdfLaTeX-008080)](#install)
[![License: MIT or Apache-2.0](https://img.shields.io/badge/license-MIT%20%2F%20Apache--2.0-blue)](#license)

One report class and three Beamer themes in plain LaTeX, for UTC students
and researchers: reports, project defenses and mathematical seminars.

<a href="docs/pdf/slides-applied.pdf"><img src="docs/previews/slides-applied.png" width="720" alt="UTCApplied slide with a yellow rule under the title, a definition and a boxed theorem"></a>

</div>

## Features

- **Look published** - theorems, algorithms, charts and tables come already styled.
- **Write once, present three ways** - the same slides, in Applied, Classical or Seminar style.
- **French or English** - your report switches language, with compact and black-and-white options.
- **UTC colors built in** - add your logo file and it appears on the covers.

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

It ends with `All documents compiled cleanly.` Your PDFs are in `report/build/` and `slides/build/`.

**Overleaf:** zip `report/` or `slides/`, upload it as a new project, and select **pdfLaTeX**.

## Use the templates

Put your title and names in [`report/metadata.tex`](report/metadata.tex) or [`slides/metadata.tex`](slides/metadata.tex), then write. [Usage guide](docs/usage.md): entry points, build commands and more previews.

## See the output

Full PDFs: [report](docs/pdf/report.pdf), [Applied](docs/pdf/slides-applied.pdf), [Classical](docs/pdf/slides-classical.pdf) and [Seminar](docs/pdf/slides-seminar.pdf).

| Report cover | Report: mathematics | Report: figures, tables and code |
| :---: | :---: | :---: |
| <a href="docs/pdf/report.pdf"><img src="docs/previews/report-cover.png" width="240" alt="Report cover with the title between two yellow rules"></a> | <a href="docs/pdf/report.pdf"><img src="docs/previews/report-math.png" width="240" alt="Report page with section rules, a definition, a theorem and a proof"></a> | <a href="docs/pdf/report.pdf"><img src="docs/previews/report-results.png" width="240" alt="Report page with a diagram, a chart, a table, an algorithm and a Python listing"></a> |

## UTC logo

The official UTC logo is omitted from this public repository in accordance with [UTC logo terms](https://www.utc.fr/mentions-legales/). If you have permission to use it (for example as a UTC student or staff member), drop `logo_UTC.pdf` from [Graphismes-UTC](https://gitlab.utc.fr/LaTeX-UTC/Graphismes-UTC) into:

- `report/branding/logo_UTC.pdf` (report cover)
- `slides/branding/logo_UTC.pdf` (slide cover only)

Both templates load it automatically (`branding/` is gitignored).

## Contributing

Issues and pull requests are welcome. [CONTRIBUTING.md](CONTRIBUTING.md) has the checks to run and the guidelines.

## License

[MIT](LICENSE-MIT) or [Apache-2.0](LICENSE-APACHE), at your option. The distributed PDF examples embed subsets of TeX Live fonts ([Latin Modern](https://ctan.org/pkg/lm), [AMS fonts](https://ctan.org/pkg/amsfonts)).
