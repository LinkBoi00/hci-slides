# make        builds out/main.pdf from main.tex and every phaseN.tex
# make clean  deletes the out/ folder, including the PDF

LATEX   := xelatex -interaction=nonstopmode -halt-on-error -output-directory=out
SOURCES := main.tex $(wildcard phase*.tex) $(wildcard img/*)

ifeq ($(OS),Windows_NT)
SHELL  := cmd.exe
MKDIR  := if not exist out mkdir out
REMOVE := if exist out rmdir /S /Q out
else
MKDIR  := mkdir -p out
REMOVE := rm -rf out
endif

.PHONY: all clean
.DELETE_ON_ERROR:

all: out/main.pdf

# Two runs: the first collects page numbers and sections, the second uses them.
out/main.pdf: $(SOURCES)
	$(MKDIR)
	$(LATEX) main.tex
	$(LATEX) main.tex

clean:
	$(REMOVE)
