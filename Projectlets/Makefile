PROJECTS=00_hello

.PHONY: all release
all:
	alr toolchain -n --select gnat_native
	$(foreach dir,$(PROJECTS),$(MAKE) -C $(dir) all;)

release:
	$(foreach dir,$(PROJECTS),$(MAKE) -C $(dir) release;)
