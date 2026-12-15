# ============================================================
# Main Makefile commands
# ============================================================
#
# make
#   Default command.
#   Executes the full development build:
#       • runs all Python scripts
#       • generates auxiliary/version files
#       • compiles the LaTeX document
#
# make build
#   Same as `make`.
#   Produces the standard PDF document.
#
# make production
#   Builds the production version of the document (todo's are removed from the final PDF).
#   Compiles LaTeX with:
#
#       \draft{0}
#
#   and generates:
#
#       production_$(MAIN).pdf
#
# make clean
#   Removes LaTeX auxiliary/build files
#   while keeping the generated PDFs and python scripts stamps.
#
# make cleanall
#   Performs a complete cleanup:
#       • removes auxiliary files
#       • removes generated PDFs
#       • removes build/stamp directories
#
# ============================================================

RM = rm -rf
PYTHON = python3
MKDIR = mkdir -p

MAIN = analisi_statistica_dei_dati
PY_DIR = scripts

OUT_DIR = .build
STAMP_DIR = .stamps
REQUIRED_DIRS = $(OUT_DIR) images tables code $(OUT_DIR)/chapters $(OUT_DIR)/appendices $(OUT_DIR)/additional

LATEXMK = latexmk -pdf -shell-escape -interaction=nonstopmode -halt-on-error -auxdir=$(OUT_DIR) -silent -file-line-error

VERSION := $(shell git describe --tags --always --abbrev=0)

# ------------------------
PY_SOURCES  = $(wildcard $(PY_DIR)/*.py)

SOURCES = $(PY_SOURCES)

STAMPS = $(patsubst %.py,$(STAMP_DIR)/%.stamp,$(SOURCES))

# ------------------------
all: build

build: $(REQUIRED_DIRS) $(STAMPS) version
	$(LATEXMK) -jobname=$(MAIN) $(MAIN).tex

production: $(REQUIRED_DIRS) $(STAMPS) version
	$(LATEXMK) -jobname=production_$(MAIN) \
		-pdflatex='pdflatex %O "\def\draft{0}\input{%S}"' \
		$(MAIN).tex

$(STAMP_DIR)/%.stamp: %.py | $(STAMP_DIR)
	@$(MKDIR) $(dir $@)
	$(PYTHON) $<
	@echo "Executed $<" > $@

$(REQUIRED_DIRS) $(STAMP_DIR):
	$(MKDIR) $@

version: | $(OUT_DIR)
	printf '\\newcommand{\\version}{%s}\n' "$(VERSION)" > $(OUT_DIR)/version.tex

clean:
	$(LATEXMK) -c
	$(RM) $(OUT_DIR)

cleanall: clean
	$(LATEXMK) -C
	$(RM) $(MAIN).pdf production_$(MAIN).pdf $(REQUIRED_DIRS) $(STAMP_DIR)