#!/bin/bash

rm -rf /build_output/*
rm -rf ./binutils
cp -r /benchmark/src/binutils ./

cd binutils
CONFIG_OPTIONS="--disable-shared --disable-gdb \
                 --disable-libdecnumber --disable-readline \
                 --disable-sim --disable-ld"
./configure $CONFIG_OPTIONS || exit 1
make || exit 1
cp binutils/readelf /build_output/readelf || exit 1
cp binutils/nm-new /build_output/nm || exit 1
cp binutils/objdump /build_output/objdump || exit 1
cp binutils/strip-new /build_output/strip || exit 1

# Uncomment these line after stablized.
#cd ../
#rm -rf ./binutils
