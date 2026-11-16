#!/bin/bash

pushd 00_hello ; alr build ; codemd -Ddoc *.gpr src/* ; popd