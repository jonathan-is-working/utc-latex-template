LATEXMK ?= latexmk
PDFTOPPM ?= pdftoppm
FLAGS := -pdf -Werror -interaction=nonstopmode -halt-on-error -file-line-error

# Reproducible PDF timestamps for clean diffs.
export SOURCE_DATE_EPOCH ?= 1796601600

.PHONY: all report slides-classical slides-seminar slides-applied check previews clean

all: report slides-classical slides-seminar slides-applied

report:
	cd report && $(LATEXMK) $(FLAGS) -outdir=build main.tex

slides-classical:
	cd slides && $(LATEXMK) $(FLAGS) -outdir=build main-classical.tex

slides-seminar:
	cd slides && $(LATEXMK) $(FLAGS) -outdir=build main-seminar.tex

slides-applied:
	cd slides && $(LATEXMK) $(FLAGS) -outdir=build main-applied.tex

check: all
	@set -eu; \
	for pdf in report/build/main.pdf slides/build/main-classical.pdf \
	           slides/build/main-seminar.pdf slides/build/main-applied.pdf; do \
	  info=$$(LC_ALL=C pdfinfo "$$pdf"); \
	  printf '%s\n' "$$info" | grep -Eq '^Pages:[[:space:]]+[1-9][0-9]*$$'; \
	done; \
	for log in report/build/main.log slides/build/main-classical.log \
	           slides/build/main-seminar.log slides/build/main-applied.log; do \
	  if grep -En 'Overfull|headheight is too small|undefined references|LaTeX Warning|hyperref Warning' "$$log"; then \
	    echo "Warning found in $$log"; \
	    exit 1; \
	  fi; \
	done; \
	echo "All documents compiled cleanly."

previews: check
	mkdir -p docs/pdf docs/previews
	cp report/build/main.pdf docs/pdf/report.pdf
	cp slides/build/main-classical.pdf docs/pdf/slides-classical.pdf
	cp slides/build/main-seminar.pdf docs/pdf/slides-seminar.pdf
	cp slides/build/main-applied.pdf docs/pdf/slides-applied.pdf
	$(PDFTOPPM) -png -f 1 -l 1 -singlefile -scale-to 1000 docs/pdf/report.pdf docs/previews/report-cover
	$(PDFTOPPM) -png -f 3 -l 3 -singlefile -scale-to 1000 docs/pdf/report.pdf docs/previews/report-math
	$(PDFTOPPM) -png -f 4 -l 4 -singlefile -scale-to 1000 docs/pdf/report.pdf docs/previews/report-results
	$(PDFTOPPM) -png -f 4 -l 4 -singlefile -scale-to 1100 docs/pdf/slides-classical.pdf docs/previews/slides-classical
	$(PDFTOPPM) -png -f 4 -l 4 -singlefile -scale-to 1100 docs/pdf/slides-seminar.pdf docs/previews/slides-seminar
	$(PDFTOPPM) -png -f 4 -l 4 -singlefile -scale-to 1100 docs/pdf/slides-applied.pdf docs/previews/slides-applied
	$(PDFTOPPM) -png -f 10 -l 10 -singlefile -scale-to 1100 docs/pdf/slides-applied.pdf docs/previews/slides-applied-plot

clean:
	rm -rf report/build slides/build
