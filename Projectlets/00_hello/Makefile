.PHONY: all md logs doc book clean release reldoc

all:
	alr build

md:
	mkdir -p .codemd
	codemd -D.codemd src/*.ad*
	
logs:
	mkdir -p .codemd
	codemd -X "./bin/hello" > .codemd/log_hello.md
	codemd -X "./bin/dtypes int" > .codemd/log_dtypes_int.md
	codemd -X "./bin/dtypes float" > .codemd/log_dtypes_float.md
	codemd -X "./bin/dtypes uns" > .codemd/log_dtypes_uns.md
	codemd -X "./bin/dtypes str" > .codemd/log_dtypes_str.md
	codemd -X "./bin/dtypes enum" > .codemd/log_dtypes_enum.md
	
doc:
	cd doc ; quarto render

book: md logs reldoc

clean:
	alr clean
	rm -f doc/*.html
	rm -rf doc/*_files

release:
	cp bin/* ../bin

reldoc:
	mkdir -p ../../Book/.codemd ../../Book/src
	cp -v .codemd/*.md ../../Book/.codemd/
	cp -v doc/hello.md ../../Book/src/hello.qmd
