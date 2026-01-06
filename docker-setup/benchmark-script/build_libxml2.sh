#!/bin/bash

rm -rf /build_output/*
rm -rf ./libxml2
cp -r /benchmark/src/libxml2 ./

cd libxml2
./autogen.sh \
	--with-http=no \
	--with-python=no \
	--with-lzma=yes \
	--with-threads=no \
	--disable-shared || exit 1
make -j$(nproc) clean
make -j$(nproc) all || exit 1
cp /workspace/harness/libxml2/libxml2_xml_read_memory_fuzzer.c ./

$CC $CFLAGS -Iinclude/ -I"./src/" \
    libxml2_xml_read_memory_fuzzer.c -o xml2_read_fuzzer \
    .libs/libxml2.a $LDFLAGS $LIBS -lm -lz -llzma || exit 1
cp xml2_read_fuzzer /build_output/ || exit 1