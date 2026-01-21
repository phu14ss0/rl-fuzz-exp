#!/bin/bash
INSTALL_DIR="/build_output"
OUTPUT_BIN="djpeg"

rm -rf /build_output/*
rm -rf ./libjpeg
cp -r /benchmark/src/libjpeg ./

cd libjpeg

./configure --disable-shared

make || exit 1
make install || exit 1

cp "./$OUTPUT_BIN" "$INSTALL_DIR"/ || exit 1

exit 0
