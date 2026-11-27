#!/bin/bash

cd /fuzzer/aflpp || exit 1

patch -p1 < /workspace/aflpp-tc-birth.patch || exit 1

export LLVM_CONFIG=/usr/bin/llvm-config-12
make -j$(nproc) all NO_NYX=1 || exit 1
