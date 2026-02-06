#!/bin/bash

mkdir -p /benchmark/bin/afl

export CC="/fuzzer/afl/afl-clang-fast"
export CFLAGS="-g -fno-omit-frame-pointer -O0"
export CXX="/fuzzer/afl/afl-clang-fast++"
export CXXFLAGS="-g -fno-omit-frame-pointer -O0"

./build_libtiff.sh || exit 1
cp /build_output/* /benchmark/bin/afl/ || exit 1

./build_binutils.sh || exit 1
cp /build_output/* /benchmark/bin/afl/ || exit 1

./build_libxml2.sh || exit 1
cp /build_output/* /benchmark/bin/afl/ || exit 1

./build_libpng.sh || exit 1
cp /build_output/* /benchmark/bin/afl/ || exit 1

./build_libjpeg.sh || exit 1
cp /build_output/* /benchmark/bin/afl/ || exit 1

./build_bento4.sh || exit 1
cp /build_output/* /benchmark/bin/afl/ || exit 1

./build_libming.sh || exit 1
cp /build_output/* /benchmark/bin/afl/ || exit 1

./build_cyclonedds.sh || exit 1
cp /build_output/* /benchmark/bin/afl/ || exit 1

./build_WavPack.sh afl || exit 1
cp /build_output/* /benchmark/bin/afl/ || exit 1

./build_tcpdump.sh afl || exit 1
cp /build_output/* /benchmark/bin/afl/ || exit 1

./build_nasm.sh afl || exit 1
cp /build_output/* /benchmark/bin/afl/ || exit 1

./build_libncurses.sh afl || exit 1
cp /build_output/* /benchmark/bin/afl/ || exit 1
