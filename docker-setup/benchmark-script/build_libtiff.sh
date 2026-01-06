#!/bin/bash

rm -rf /build_output/*
rm -rf ./libtiff
cp -r /benchmark/src/libtiff ./

cd libtiff
WORK="$PWD/work"
./autogen.sh
./configure --disable-shared --prefix="$WORK" || exit 1
make || exit 1
make install || exit 1
cp /workspace/harness/libtiff/tiff_read_rgba_fuzzer.c ./
$CC $CFLAGS -I$WORK/include \
  tiff_read_rgba_fuzzer.c -o tiff_read_rgba_fuzzer \
  $WORK/lib/libtiffxx.a $WORK/lib/libtiff.a \
  -lm -lz -ljpeg -Wl,-Bstatic -llzma -Wl,-Bdynamic || exit 1
cp tiff_read_rgba_fuzzer /build_output/ || exit 1

# Uncomment these line after stablized.
#cd ../
#rm -rf ./libtiff
