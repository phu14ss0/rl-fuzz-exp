#!/bin/bash

mkdir -p /benchmark/bin/aflpp

export CC="/fuzzer/aflpp/afl-clang-fast"
export CFLAGS="-g -fno-omit-frame-pointer -Og"
export CXX="/fuzzer/aflpp/afl-clang-fast++"
export CXXFLAGS="-g -fno-omit-frame-pointer -Og"
export LDFLAGS="-fuse-ld=lld"

./build_binutils.sh || exit 1
cp /build_output/* /benchmark/bin/aflpp/ || exit 1
