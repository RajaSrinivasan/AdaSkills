all:
	$(MAKE) -C hello all list
	$(MAKE) -C packages all list
	$(MAKE) -C unittest all list
	$(MAKE) -C datastruct all list
	$(MAKE) -C generics all list
	$(MAKE) -C book all

clean:
	$(MAKE) -C hello clean
	$(MAKE) -C packages clean
	$(MAKE) -C unittest clean
	$(MAKE) -C datastruct clean
	$(MAKE) -C generics clean
	$(MAKE) -C book clean

list:
	$(MAKE) -C hello list
	$(MAKE) -C packages list
	$(MAKE) -C unittest list
	$(MAKE) -C datastruct list
	$(MAKE) -C generics list
	$(MAKE) -C book list
