#!/bin/bash

INSTALL_DIR="/build_output"
OUTPUT_BIN="swftophp"

rm -rf "$INSTALL_DIR"/*
rm -rf ./libming
cp -r /benchmark/src/libming ./

cd libming

./autogen.sh || exit 1
./configure --disable-shared --disable-freetype || exit 1

make # This command raises an error, but swftophp is successfully created.

cp "util/$OUTPUT_BIN" "$INSTALL_DIR/" || exit 1
