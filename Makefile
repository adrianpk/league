PLANTUML := plantuml
TEX := pdflatex

MAIN := claims-submission-system

PUMLS := diagrams/system.puml diagrams/data_model.puml
PNGS  := $(patsubst diagrams/%.puml,diagrams/out/%.png,$(PUMLS))

all: $(PNGS) $(MAIN).pdf

diagrams/out/%.png: diagrams/%.puml
	@mkdir -p diagrams/out
	$(PLANTUML) -tpng -o out $<

$(MAIN).pdf: $(MAIN).tex $(PNGS)
	$(TEX) -interaction=nonstopmode -halt-on-error $(MAIN).tex
	$(TEX) -interaction=nonstopmode -halt-on-error $(MAIN).tex

clean:
	rm -f *.aux *.log *.out *.toc *.pdf
	rm -f diagrams/out/*.png

.PHONY: all clean
