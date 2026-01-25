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
  -DCMAKE_C_COMPILER="${CC:-clang-18}" \
  -DCMAKE_CXX_COMPILER="${CXX:-clang++-18}" \
  -DCMAKE_C_FLAGS="${CFLAGS} -fno-omit-frame-pointer -O0" \
  -DCMAKE_CXX_FLAGS="${CXXFLAGS} -fno-omit-frame-pointer -O0" \
  -DCMAKE_EXE_LINKER_FLAGS="${LDFLAGS}" \
  -DCMAKE_SHARED_LINKER_FLAGS="${LDFLAGS}"

cmake --build . --target idlc || exit 1

cp "./bin/$OUTPUT_BIN" "$INSTALL_DIR/" || exit 1
