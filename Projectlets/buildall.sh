#!/bin/bash
alr toolchain --select gnat_native
pushd 00_hello ; alr build ; codemd -Ddoc *.gpr src/* ; popd