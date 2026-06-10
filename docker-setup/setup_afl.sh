#!/bin/bash

cd /fuzzer/afl || exit 1
make && cd llvm_mode && make
