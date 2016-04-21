SPECS := $(wildcard *.ads)
BODIES := $(wildcard *.adb)
LISTINGS := $(SPECS:%.ads=%.ads.lis) $(BODIES:%.adb=%.adb.lis)
EXECS=markov testfoods
LOGS= $(addsuffix .log,$(EXECS))
all:
	gprbuild -P datastruct

clean:
	gprclean -P datastruct
	rm -f $(LISTINGS)
	rm -f *.log

%.ads.lis : %.ads
	lister $(<) > $(@)
%.adb.lis : %.adb
	lister $(<) > $(@)

%.log :
	./$(basename $(@)) > $(@)

list: $(LISTINGS) $(LOGS)
	ls $(LOGS)

