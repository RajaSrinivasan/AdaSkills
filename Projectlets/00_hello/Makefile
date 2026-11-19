.PHONY: all md logs doc
all:
	alr build

md:
	codemd -Ddoc src/*.ad*
	
logs:
	codemd -X "../bin/dtypes int" > doc/log_dtypes_int.md
	codemd -X "../bin/dtypes float" > doc/log_dtypes_float.md
	codemd -X "../bin/dtypes uns" > doc/log_dtypes_uns.md
	codemd -X "../bin/dtypes str" > doc/log_dtypes_str.md
	codemd -X "../bin/dtypes enum" > doc/log_dtypes_enum.md
	
doc:
	cd doc ; quarto render