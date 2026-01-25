#!/bin/bash
INSTALL_DIR="/build_output"
OUTPUT_BIN="wavpack"

rm -rf "$INSTALL_DIR"/*
rm -rf ./WavPack
cp -r /benchmark/src/WavPack ./

cd WavPack

./autogen.sh || exit 1

./configure --prefix="$INSTALL_DIR" --disable-shared || exit 1
make clean
make -j$(nproc) || exit 1

cp "cli/$OUTPUT_BIN" "$INSTALL_DIR/" || exit 1
