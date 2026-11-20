PROJECTS=00_hello

.PHONY: all release
all:
	$(foreach dir,$(PROJECTS),$(MAKE) -C $(dir) all;)

release:
	$(foreach dir,$(PROJECTS),$(MAKE) -C $(dir) release;)
