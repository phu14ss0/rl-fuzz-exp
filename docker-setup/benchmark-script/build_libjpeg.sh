#!/bin/bash
INSTALL_DIR="/build_output"
OUTPUT_BIN="jpegtran"

rm -rf /build_output/*
rm -rf ./libjpeg
cp -r /benchmark/src/libjpeg ./

cd libjpeg

./configure --disable-shared

make || exit 1
make install || exit 1

# cp /workspace/harness/libjpeg/decompress.cc ./
# $CXX $CXXFLAGS -I. \
#      decompress.cc -o "$OUTPUT_BIN" \
#      $LDFLAGS ./.libs/libjpeg.a $LIBS -lm || exit

cp "./$OUTPUT_BIN" "$INSTALL_DIR"/ || exit 1

exit 0