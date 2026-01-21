#!/bin/bash

INSTALL_DIR="/build_output"
OUTPUT_BIN="djpeg"

rm -rf "$INSTALL_DIR"/*
rm -rf ./libjpeg
cp -r /benchmark/src/libjpeg ./

cd libjpeg

./configure --disable-shared

make || exit 1

cp "./$OUTPUT_BIN" "$INSTALL_DIR/" || exit 1
