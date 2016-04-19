all:
	gprbuild -P hello
	gprbuild -P table
	gprbuild -P blood_chem

clean:
	gprclean -P hello
	gprclean -P table
	gprclean -P blood_chem
	rm -f *.txt
	rm -f *.log

list: all
	lister hello.adb > hello.adb.txt
	lister hello_attribs.adb > hello_attribs.adb.txt
	lister table.adb > table.adb.txt
	lister blood_chem.adb > blood_chem.adb.txt
	./hello > hello.log
	./hello_attribs > hello_attribs.log
	./table > table.log
	./blood_chem > blood_chem.log
