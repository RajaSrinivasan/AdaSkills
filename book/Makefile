all: hello
	latex main
	dvips main
	ps2pdf main.ps

hello:
	lister ../hello/hello.adb > hello.adb.txt
	lister ../hello/table.adb > table.adb.txt
	lister ../hello/blood_chem.adb > blood_chem.adb.txt
	../hello/hello > hello.log
	../hello/table > table.log
	../hello/blood_chem > blood_chem.log
