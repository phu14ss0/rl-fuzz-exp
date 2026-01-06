#!/bin/bash

rm -rf /build_output/*
rm -rf ./jhead
cp -r /benchmark/src/jhead ./

cd jhead
make CFLAGS="$CFLAGS" LDFLAGS="$LDFLAGS" || exit 1

cp ./jhead /build_output/ || exit 1

# Uncomment these line after stablized.
#cd ../
#rm -rf ./jhead
