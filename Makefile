main.pdf: main.dvi
	dvipdfmx -f font.map main.dvi

main.dvi: *.tex
	cp main.tex tmp.tex
	platex tmp.tex
	pbibtex tmp.aux
	platex tmp.tex
	platex tmp.tex
	platex tmp.tex
	mv tmp.dvi main.dvi

clean:
	rm -f *.aux *.log *.dvi *.bbl *.blg *.ilg *.idx *.toc *.ind tmp.*
