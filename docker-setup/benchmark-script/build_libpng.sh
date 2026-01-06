#!/bin/bash

rm -rf /build_output/*
rm -rf ./libpng
cp -r /benchmark/src/libpng ./

cd libpng
autoreconf -f -i
./configure --disable-shared || exit 1
make || exit 1

cp /workspace/harness/libpng/libpng_read_fuzzer.c ./
$CC $CFLAGS -I. \
     libpng_read_fuzzer.c -o libpng_read_fuzzer \
     $LDFLAGS .libs/libpng17.a $LIBS -lz -lm || exit 1

cp libpng_read_fuzzer /build_output/ || exit 1
