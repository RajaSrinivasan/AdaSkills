all: hello
	latex main
	dvips main
	ps2pdf main.ps

hello:
	lister ../ch2/hello.adb > hello.adb.txt
	lister ../ch2/table.adb > table.adb.txt
	lister ../ch2/blood_chem.adb > blood_chem.adb.txt
	../ch2/hello > hello.log
	../ch2/table > table.log
	../ch2/blood_chem > blood_chem.log
