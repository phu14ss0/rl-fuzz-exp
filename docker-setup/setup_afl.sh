#!/bin/bash

# git clone https://github.com/google/AFL.git /fuzzer/afl || exit 1
cp -r /workspace/AFL /fuzzer/afl || exit 1
cd /fuzzer/afl || exit 1
# git checkout timestamp || exit 1
make && cd llvm_mode && make
