#!/bin/bash
INSTALL_DIR="/build_output"
OUTPUT_BIN="tcpdump"

rm -rf "$INSTALL_DIR"/*
rm -rf ./tcpdump
cp -r /benchmark/src/libpcap-1.9.0 ./
cp -r /benchmark/src/tcpdump ./

cd libpcap-1.9.0
./configure --enable-shared=no || exit 1
make || exit 1
cd ..

cd tcpdump
./configure --disable-shared || exit 1
make || exit 1

cp "./$OUTPUT_BIN" "$INSTALL_DIR/" || exit 1
