#!/bin/bash
INSTALL_DIR="/build_output"
OUTPUT_BIN="swftophp"

rm -rf /build_output/*
rm -rf ./libming
cp -r /benchmark/src/libming ./

cd libming

cp /workspace/patches/swf4compiler.flex ./src/actioncompiler/swf4compiler.flex
cp /workspace/patches/swf5compiler.flex ./src/actioncompiler/swf5compiler.flex

./autogen.sh
./configure --disable-shared

make || exit 1
make install || exit 1

ldconfig

cp "util/$OUTPUT_BIN" "$INSTALL_DIR"/ || exit 1

echo "--- 빌드 및 $INSTALL_DIR 복사 성공 (모드: $BUILD_MODE) ---"
exit 0