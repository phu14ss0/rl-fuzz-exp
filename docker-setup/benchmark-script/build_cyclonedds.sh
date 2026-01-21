#!/bin/bash

INSTALL_DIR="/build_output"
OUTPUT_BIN="idlc"

rm -rf "$INSTALL_DIR"/*
rm -rf ./cyclonedds
cp -r /benchmark/src/cyclonedds ./


cd cyclonedds
mkdir cmakebuild
cd cmakebuild

cmake .. \
  -DCMAKE_INSTALL_PREFIX="./" \
  -DCMAKE_C_FLAGS="-g -fno-omit-frame-pointer -O0" \
  -DCMAKE_CXX_FLAGS="-g -fno-omit-frame-pointer -O0"

cmake --build . --target idlc || exit 1

cp "./bin/$OUTPUT_BIN" "$INSTALL_DIR/" || exit 1
