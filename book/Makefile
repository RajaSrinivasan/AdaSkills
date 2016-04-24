all: hello packages unittest datastruct generics
	latex main
	latex main
	dvips main
	ps2pdf main.ps

allold:
	latex main
	latex main
	dvips main
	ps2pdf main.ps

clean:
	rm -f *.lis
	rm -f *.log
	rm -f *.aux
	rm -f *.dvi
	rm -f *.out
	rm -f *.pdf
	rm -f *.ps
	rm -f *.toc

hello:
	cp ../hello/*.lis .
	cp ../hello/*.log .

packages:
	cp ../packages/*.lis .
	cp ../packages/*.log .

unittest:
	cp ../unittest/*.lis .
	cp ../unittest/*.log .

datastruct:
	cp ../datastruct/*.lis .
	cp ../datastruct/*.log .

generics:
	cp ../generics/*.lis .
	cp ../generics/*.log .

