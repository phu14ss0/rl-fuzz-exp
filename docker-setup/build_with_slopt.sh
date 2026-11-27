#!/bin/bash

mkdir -p /benchmark/bin/slopt

export CC="/fuzzer/slopt/afl-clang-fast"
export CFLAGS="-g -fno-omit-frame-pointer -Og"
export CXX="/fuzzer/slopt/afl-clang-fast++"
export CXXFLAGS="-g -fno-omit-frame-pointer -Og"
export LDFLAGS="-fuse-ld=lld"

./build_binutils.sh || exit 1
cp /build_output/* /benchmark/bin/slopt/ || exit 1
