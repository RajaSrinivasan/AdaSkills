all:
	gprbuild -P complex_unit_test

list: all
	lister complex_tests.ads > complex_tests.ads.txt
	lister complex_tests.adb > complex_tests.adb.txt
	lister complex_suite.ads > complex_suite.ads.txt
	lister complex_suite.adb > complex_suite.adb.txt
	lister complex_unit_test.adb > complex_unit_test.adb.txt
	complex_unit_test > complex_unit_test.log

clean:
	gprclean -P complex_unit_test
	rm -f *.txt
	rm -f *.log

