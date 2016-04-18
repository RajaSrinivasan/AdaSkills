all:
	gprbuild -P packages
clean:
	gprclean -P packages
	rm -f *.txt
	rm -f *.log

list: all
	lister statistics.ads > statistics.ads.txt
	lister statistics.adb > statistics.adb.txt
	lister statistics-random.adb > statistics-random.adb.txt
	lister statistics-random.ads > statistics-random.ads.txt
	lister statistics-dependance.ads > statistics-dependance.ads.txt
	lister statistics-dependance.adb > statistics-dependance.adb.txt
	lister test1.adb > test1.adb.txt
	lister test2.adb > test2.adb.txt
	lister test3.adb > test3.adb.txt
	./test1 > test1.log
	./test2 > test2.log
	./test3 > test3.log
