# Build both CVs with pdflatex (twice, for links) and check each fits one page.
DOCS := en/samuel-rubens-resume pt/samuel-rubens-curriculo

all: $(DOCS:=.pdf)

%.pdf: %.tex shared/style.tex
	cd $(dir $<) && pdflatex -interaction=nonstopmode -halt-on-error $(notdir $<) >/dev/null && pdflatex -interaction=nonstopmode -halt-on-error $(notdir $<) >/dev/null

check: all
	@for d in $(DOCS); do p=$$(pdfinfo $$d.pdf | awk '/^Pages:/ {print $$2}'); \
	  if [ "$$p" != 1 ]; then echo "$$d.pdf has $$p pages (must be 1)"; exit 1; fi; echo "$$d.pdf: 1 page"; done

clean:
	rm -f */*.aux */*.log */*.out */*.pdf

.PHONY: all check clean
