PROJECTS=00_hello

.PHONY: all release book
all:
	alr toolchain --select gnat_native
	$(foreach dir,$(PROJECTS),$(MAKE) -C $(dir) all;)

release:
	mkdir -p bin
	$(foreach dir,$(PROJECTS),$(MAKE) -C $(dir) release;)

book:
	$(foreach dir,$(PROJECTS),$(MAKE) -C $(dir) book;)