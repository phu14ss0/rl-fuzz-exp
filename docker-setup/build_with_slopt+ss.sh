#!/bin/bash

mkdir -p /benchmark/bin/slopt+ss

export CC="/fuzzer/slopt+ss/afl-clang-fast"
export CFLAGS="-g -fno-omit-frame-pointer -Og"
export CXX="/fuzzer/slopt+ss/afl-clang-fast++"
export CXXFLAGS="-g -fno-omit-frame-pointer -Og"
export LDFLAGS="-fuse-ld=lld"

./build_binutils.sh || exit 1
cp /build_output/* /benchmark/bin/slopt+ss/ || exit 1
