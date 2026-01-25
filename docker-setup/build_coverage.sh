#!/bin/bash

mkdir -p /benchmark/bin/cov

export CC=/usr/lib/llvm-18/bin/clang
export CFLAGS="-g -fprofile-instr-generate -fcoverage-mapping"
export CXX=/usr/lib/llvm-18/bin/clang++
export CXXFLAGS="-g -fprofile-instr-generate -fcoverage-mapping"
export LDFLAGS="-fprofile-instr-generate -fcoverage-mapping"
export PATH=/usr/lib/llvm-18/bin:$PATH

./build_libtiff.sh coverage || exit 1
cp /build_output/* /benchmark/bin/cov/ || exit 1

./build_binutils.sh coverage || exit 1
cp /build_output/* /benchmark/bin/cov/ || exit 1

./build_libxml2.sh coverage || exit 1
cp /build_output/* /benchmark/bin/cov/ || exit 1

./build_libpng.sh coverage || exit 1
cp /build_output/* /benchmark/bin/cov/ || exit 1

./build_libjpeg.sh coverage || exit 1
cp /build_output/* /benchmark/bin/cov/ || exit 1

./build_bento4.sh coverage || exit 1
cp /build_output/* /benchmark/bin/cov/ || exit 1

./build_libming.sh coverage || exit 1
cp /build_output/* /benchmark/bin/cov/ || exit 1

./build_cyclonedds.sh coverage || exit 1
cp /build_output/* /benchmark/bin/cov/ || exit 1

./build_WavPack.sh coverage || exit 1
cp /build_output/* /benchmark/bin/cov/ || exit 1

./build_tcpdump.sh coverage || exit 1
cp /build_output/* /benchmark/bin/cov/ || exit 1
