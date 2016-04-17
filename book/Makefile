all: hello packages unittest
	latex main
	latex main
	dvips main
	ps2pdf main.ps

clean:
	rm *.txt
	rm *.log
hello:
	lister ../hello/hello.adb > hello.adb.txt
	lister ../hello/table.adb > table.adb.txt
	lister ../hello/blood_chem.adb > blood_chem.adb.txt
	../hello/hello > hello.log
	../hello/table > table.log
	../hello/blood_chem > blood_chem.log

packages:
	lister ../packages/statistics.ads > statistics.ads.txt
	lister ../packages/statistics.adb > statistics.adb.txt
	lister ../packages/statistics-random.adb > statistics-random.adb.txt
	lister ../packages/statistics-random.ads > statistics-random.ads.txt
	lister ../packages/statistics-dependance.ads > statistics-dependance.ads.txt
	lister ../packages/statistics-dependance.adb > statistics-dependance.adb.txt
	lister ../packages/test1.adb > test1.adb.txt
	lister ../packages/test2.adb > test2.adb.txt
	lister ../packages/test3.adb > test3.adb.txt
	../packages/test1 > test1.log
	../packages/test2 > test2.log
	../packages/test3 > test3.log

unittest:
	../unittest/complex_unit_test >complex_unit_test.log
