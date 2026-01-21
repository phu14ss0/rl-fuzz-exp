#!/bin/bash

INSTALL_DIR="/build_output"
OUTPUT_BIN="mp42aac"

rm -rf "$INSTALL_DIR"/*
rm -rf ./Bento4
cp -r /benchmark/src/Bento4 ./

cd Bento4
mkdir cmakebuild
cd cmakebuild

cmake ..\
    -DBENTO4_BUILD_SHARED_LIBS=NO \
    -DCMAKE_INSTALL_PREFIX="$INSTALL_DIR" \
    -DCMAKE_BUILD_TYPE=Debug \
    -G "Unix Makefiles" \
    || exit 1

make "$OUTPUT_BIN" -j$(nproc) || exit 1

cp "./$OUTPUT_BIN" "$INSTALL_DIR/" || exit 1
