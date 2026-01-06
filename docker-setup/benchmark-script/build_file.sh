#!/bin/bash

rm -rf /build_output/*
rm -rf ./file
cp -r /benchmark/src/file ./

cd file
autoreconf -fi && autoconf || exit 1
./configure --disable-shared --host=x86_64-pc-linux-gnu || exit 1
make FILE_COMPILE=/workspace/file/src/file || exit 1
cp ./src/file /build_output/ || exit 1

# The intention of CoFuzz's authors seems to be: "file -m magic/Magdir/magic @@"
cp magic/Magdir/magic /workspace/ || exit 1

# Uncomment these line after stablized.
#cd ../
#rm -rf ./file
