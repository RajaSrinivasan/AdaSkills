all: hello packages unittest datastruct
	latex main
	latex main
	dvips main
	ps2pdf main.ps

clean:
	rm -f *.txt
	rm -f *.log
	rm -f *.aux
	rm -f *.dvi
	rm -f *.out
	rm -f *.pdf
	rm -f *.ps
	rm -f *.toc

hello:
	cp ../hello/*.txt .
	cp ../hello/*.log .

packages:
	cp ../packages/*.txt .
	cp ../packages/*.log .

unittest:
	cp ../unittest/*.txt .
	cp ../unittest/*.log .

datastruct:
	cp ../datastruct/*.lis .
	cp ../datastruct/*.log .

