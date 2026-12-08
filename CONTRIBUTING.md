# Contributing

Open an issue with the document entry point, TeX Live version, build command,
and minimal example reproducing the issue. Attach the relevant log excerpt or
PDF page for layout bugs.

## Local Verification

Run these commands from a fresh checkout before opening a pull request.
Regenerate the distributable PDFs and previews whenever visual output changes.

```sh
git diff --check
make clean
make check
make previews
```

## Guidelines

- Keep `report/` and `slides/` fully self-contained and compilable with standard
  `pdflatex` (no `--shell-escape` dependencies).
- Keep typography uniform (Latin Modern Roman/Sans + Math) and avoid decorative
  chrome (no shadows, gradients, progress bars, or dashboard KPI blocks).
- Keep all three Beamer themes (`UTCClassical`, `UTCSeminar`, `UTCApplied`)
  compatible with `16:9`, `4:3`, and `handout` modes.
- Inspect every changed PDF visually for clipped equations, stranded headings,
  overflowing floats, or shifting overlays.
- Never commit copyrighted institutional logos (`branding/` is gitignored) or
  personal data in sample sources or PDF metadata.

By contributing, you agree that your contributions are licensed under the
project's terms (MIT OR Apache-2.0).
