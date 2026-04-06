#!/bin/bash

mkdir -p /benchmark/bin/aflpp

export CC="/fuzzer/aflpp/afl-clang-fast"
export CFLAGS="-g -fno-omit-frame-pointer -Og"
export CXX="/fuzzer/aflpp/afl-clang-fast++"
export CXXFLAGS="-g -fno-omit-frame-pointer -Og"
export LDFLAGS="-fuse-ld=lld"

./build_libtiff.sh || exit 1
cp /build_output/* /benchmark/bin/aflpp/ || exit 1

./build_binutils.sh || exit 1
cp /build_output/* /benchmark/bin/aflpp/ || exit 1

./build_libxml2.sh || exit 1
cp /build_output/* /benchmark/bin/aflpp/ || exit 1

./build_libpng.sh || exit 1
cp /build_output/* /benchmark/bin/aflpp/ || exit 1

./build_libming.sh || exit 1
cp /build_output/* /benchmark/bin/aflpp/ || exit 1

./build_cyclonedds.sh || exit 1
cp /build_output/* /benchmark/bin/aflpp/ || exit 1

./build_tcpdump.sh || exit 1
cp /build_output/* /benchmark/bin/aflpp/ || exit 1

./build_nasm.sh || exit 1
cp /build_output/* /benchmark/bin/aflpp/ || exit 1

./build_libncurses.sh || exit 1
cp /build_output/* /benchmark/bin/aflpp/ || exit 1
