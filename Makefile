all:
	$(MAKE) -C hello all list
	$(MAKE) -C packages all list
	$(MAKE) -C unittest all list
	$(MAKE) -C book all

clean:
	$(MAKE) -C hello clean
	$(MAKE) -C packages clean
	$(MAKE) -C unittest clean
	$(MAKE) -C book clean
