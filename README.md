<div align="center">

# UTC LaTeX Templates

**Content-first academic report and mathematical Beamer templates for UTC students and researchers.**

*Four clean, zero-clutter LaTeX templates: one paper-like report class and three distinct academic Beamer philosophies.*

[![CI](https://img.shields.io/github/actions/workflow/status/jonathan-is-working/utc-latex-template/ci.yml?branch=main&style=for-the-badge&logo=githubactions&logoColor=white&label=CI)](https://github.com/jonathan-is-working/utc-latex-template/actions/workflows/ci.yml)
[![LaTeX](https://img.shields.io/badge/LaTeX-pdfLaTeX-008080?style=for-the-badge&logo=latex&logoColor=white)](#-quick-start)
[![License](https://img.shields.io/badge/License-MIT%20%2F%20Apache--2.0-blue?style=for-the-badge)](#-license)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen?style=for-the-badge)](CONTRIBUTING.md)

<p align="center">
  <a href="#preview">Preview</a> •
  <a href="#features">Features</a> •
  <a href="#quick-start">Quick Start</a> •
  <a href="#utc-logo">UTC Logo</a> •
  <a href="#commands">Commands</a> •
  <a href="#license">License</a>
</p>

</div>

---

## Preview

### Academic Report (`utcreport.cls`)

Paper-like single-font report class (100% Latin Modern) with full-width UTC cover rules, standalone table of contents, `algorithm2e`, `booktabs`, `pgfplots`, and UTF-8 code listings.

| Cover | Mathematics & Structure | Figures, Tables & Code |
| :---: | :---: | :---: |
| <a href="docs/pdf/report.pdf"><img src="docs/previews/report-cover.png" width="240" alt="UTC report cover with double yellow rules and clean Latin Modern typography"></a> | <a href="docs/pdf/report.pdf"><img src="docs/previews/report-math.png" width="240" alt="Report page showing section rules, theorem, proof, and running header"></a> | <a href="docs/pdf/report.pdf"><img src="docs/previews/report-results.png" width="240" alt="Report page showing TikZ figure, pgfplots chart, booktabs table, algorithm2e, and Python listing"></a> |

Download: [Report PDF](docs/pdf/report.pdf)

### Beamer Slides (`UTCApplied`)

Applied / Engineering theme in Boyd / Stanford / IEEE spirit with top-aligned frames (`[t]`), official UTC accents, and full `16:9`, `4:3`, and `handout` compatibility.

| Title Slide | Theorem & Formula | Numerical Convergence |
| :---: | :---: | :---: |
| <a href="docs/pdf/slides-applied.pdf"><img src="docs/previews/slides-applied-cover.png" width="280" alt="UTCApplied Beamer cover slide with clean sans-serif typography and yellow accent rule"></a> | <a href="docs/pdf/slides-applied.pdf"><img src="docs/previews/slides-applied.png" width="280" alt="UTCApplied Beamer slide with anthracite header and mathematical theorem"></a> | <a href="docs/pdf/slides-applied.pdf"><img src="docs/previews/slides-applied-plot.png" width="280" alt="UTCApplied Beamer slide with pgfplots log-log convergence chart and booktabs table"></a> |

Download: [Applied PDF](docs/pdf/slides-applied.pdf) · Also included on the same [`slides/frames.tex`](slides/frames.tex): [Classical PDF](docs/pdf/slides-classical.pdf) (`UTCClassical`) and [Seminar PDF](docs/pdf/slides-seminar.pdf) (`UTCSeminar`).

---

## Features

- **Zero visual clutter**: pure white canvas, no progress bars, no dashboard KPI cards, no shadows.
- **Paper-grade report class**: unified Latin Modern typography, French/English options, compact lab mode, and monochrome print mode.
- **Three distinct Beamer styles**: switch between Applied, Classical, and Seminar without rewriting a single frame.
- **Standard `pdflatex` toolchain**: works locally and on Overleaf out of the box with no `--shell-escape`.
- **Official UTC palette**: built-in `Graphismes-UTC` colors with automatic local logo detection when authorized.

---

## Quick Start

**Prerequisites:** TeX Live (`pdflatex`, `bibtex`), `latexmk`, GNU Make, and `poppler-utils`.

```sh
sudo apt-get install make latexmk lmodern poppler-utils \
  texlive-fonts-recommended texlive-lang-french texlive-latex-extra \
  texlive-pictures texlive-science
git clone https://github.com/jonathan-is-working/utc-latex-template.git
cd utc-latex-template
make check
```

| Template | Entry point | Edit metadata & content |
| :--- | :--- | :--- |
| Academic report | [`report/main.tex`](report/main.tex) | [`report/metadata.tex`](report/metadata.tex), [`report/sections/`](report/sections) |
| Classical Beamer | [`slides/main-classical.tex`](slides/main-classical.tex) | [`slides/metadata.tex`](slides/metadata.tex), [`slides/frames.tex`](slides/frames.tex) |
| Mathematical Seminar | [`slides/main-seminar.tex`](slides/main-seminar.tex) | [`slides/metadata.tex`](slides/metadata.tex), [`slides/frames.tex`](slides/frames.tex) |
| Applied / Engineering | [`slides/main-applied.tex`](slides/main-applied.tex) | [`slides/metadata.tex`](slides/metadata.tex), [`slides/frames.tex`](slides/frames.tex) |

**Overleaf:** zip `report/` or `slides/`, upload as a new project, and select **pdfLaTeX**.

---

## UTC Logo

The official UTC logo is omitted from this public repository in accordance with [UTC logo terms](https://www.utc.fr/mentions-legales/). If you have permission to use it (e.g. as an UTC student or staff member), drop `logo_UTC.pdf` from [Graphismes-UTC](https://gitlab.utc.fr/LaTeX-UTC/Graphismes-UTC) into:

- `report/branding/logo_UTC.pdf` (report cover)
- `slides/branding/logo_UTC.pdf` (slide cover only)

Both templates load it automatically (`branding/` is gitignored). Add an optional partner/company logo via `\utcsetup{partnerlogo={...}}` or `\UTCsetpartnerlogo{...}`.

---

## Commands

| Command | Description |
| :--- | :--- |
| `make` | Build the report and all three Beamer variants. |
| `make report` | Build the academic report (`report/build/main.pdf`). |
| `make slides-classical` | Build the Classical Beamer deck. |
| `make slides-seminar` | Build the Mathematical Seminar deck. |
| `make slides-applied` | Build the Applied / Engineering deck. |
| `make check` | Compile all documents and verify page counts with zero warnings or overfull boxes. |
| `make previews` | Refresh distributable PDFs in `docs/pdf/` and README PNGs in `docs/previews/`. |
| `make clean` | Remove local build directories. |

---

## Contributing

Issues and pull requests are welcome! See [CONTRIBUTING.md](CONTRIBUTING.md) for local checks and guidelines.

---

## License

Dual-licensed under [MIT](LICENSE-MIT) or [Apache-2.0](LICENSE-APACHE), at your option. Distributed PDF examples embed subsets of TeX Live fonts ([Latin Modern](https://ctan.org/pkg/lm), [AMS fonts](https://ctan.org/pkg/amsfonts)).

<div align="center">
  <sub>Built for UTC students, project defenses, and mathematical seminars.</sub>
</div>
