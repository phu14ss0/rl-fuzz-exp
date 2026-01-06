#!/bin/bash

mkdir -p /benchmark/bin/afl

export CC="/fuzzer/afl/afl-clang-fast"
export CFLAGS="-g -fno-omit-frame-pointer -O0"
export CXX="/fuzzer/afl/afl-clang-fast++"
export CXXFLAGS="-g -fno-omit-frame-pointer -O0"

export AFL_CFG_DIR="/output"

./build_jhead.sh afl || exit 1
cp /build_output/* /benchmark/bin/afl/ || exit 1

./build_file.sh afl || exit 1
cp /build_output/* /benchmark/bin/afl/ || exit 1

./build_libtiff.sh afl || exit 1
cp /build_output/* /benchmark/bin/afl/ || exit 1

./build_binutils.sh afl || exit 1
cp /build_output/* /benchmark/bin/afl/ || exit 1

./build_libxml2.sh afl || exit 1
cp /build_output/* /benchmark/bin/afl/ || exit 1

./build_libpng.sh afl || exit 1
cp /build_output/* /benchmark/bin/afl/ || exit 1

./build_libjpeg.sh afl || exit 1
cp /build_output/* /benchmark/bin/afl/ || exit 1

./build_bento4.sh afl || exit 1
cp /build_output/* /benchmark/bin/afl/ || exit 1

# ./build_libming.sh afl || exit 1
# cp /build_output/* /benchmark/bin/afl/ || exit 1

# ./build_cyclonedds.sh afl || exit 1
# cp /build_output/* /benchmark/bin/afl/ || exit 1
