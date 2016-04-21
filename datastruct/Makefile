SPECS := $(wildcard *.ads)
BODIES := $(wildcard *.adb)
LISTINGS := $(SPECS:%.ads=%.ads.lis) $(BODIES:%.adb=%.adb.lis)
EXECS=markov testfoods
LOGS= $(addsuffix .log,$(EXECS))
EXECDIR=../build
all:
	gprbuild -p -P datastruct

clean:
	gprclean -P datastruct
	rm -f $(LISTINGS)
	rm -f *.log

%.ads.lis : %.ads
	lister $(<) > $(@)
%.adb.lis : %.adb
	lister $(<) > $(@)

%.log :
	$(EXECDIR)/$(basename $(@)) > $(@)

list: all $(LISTINGS) $(LOGS)


