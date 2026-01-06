#!/bin/bash

INSTALL_DIR="/build_output"
BUILD_DIR="cmakebuild"
OUTPUT_BIN="fuzz_sample_deser"

rm -rf /build_output/*
rm -rf ./cyclonedds
cp -r /benchmark/src/cyclonedds ./


cd cyclonedds
mkdir cmakebuild
cd cmakebuild

cmake .. \
  -DCMAKE_INSTALL_PREFIX="./" \
  -DCMAKE_C_FLAGS="-g -fno-omit-frame-pointer -O0" \
  -DCMAKE_CXX_FLAGS="-g -fno-omit-frame-pointer -O0"
# make -j"$(nproc)" || exit 1

# make install || exit 1

cmake --build . --target idlc || exit 1

cp ./bin/"$OUTPUT_BIN" "$INSTALL_DIR"/ || exit 1

if [ -f "$INSTALL_DIR/$OUTPUT_BIN" ]; then
    exit 0
else
    exit 1
fi