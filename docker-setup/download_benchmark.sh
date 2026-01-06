#!/bin/bash

mkdir /benchmark/src
cd /benchmark/src

# jhead
git clone https://github.com/Matthias-Wandel/jhead.git || exit 1
cd jhead
git checkout f0a884
cd ..

# file
git clone https://github.com/file/file.git || exit 1
cd file
git checkout d17d8e
cd ..

# libtiff
wget https://download.osgeo.org/libtiff/tiff-4.2.0.tar.gz || exit 1
tar -xf tiff-4.2.0.tar.gz
rm tiff-4.2.0.tar.gz
mv tiff-4.2.0 libtiff

# binutil
wget https://ftp.gnu.org/gnu/binutils/binutils-2.37.tar.gz || exit 1
tar -xf binutils-2.37.tar.gz
rm binutils-2.37.tar.gz
mv binutils-2.37 binutils

# libxml2
wget https://download.gnome.org/sources/libxml2/2.9/libxml2-2.9.12.tar.xz || exit 1
tar -xf libxml2-2.9.12.tar.xz
rm libxml2-2.9.12.tar.xz
mv libxml2-2.9.12 libxml2

# libpng
git clone --branch libpng17 --single-branch https://github.com/pnggroup/libpng.git || exit 1


# libjpeg
wget https://www.ijg.org/files/jpegsrc.v9c.tar.gz
tar -xzvf jpegsrc.v9c.tar.gz
rm jpegsrc.v9c.tar.gz
mv jpeg-9c libjpeg

# Bento4
git clone https://github.com/axiomatic-systems/Bento4.git
cd Bento4
git checkout 7ddec0
cd ..

# libming
git clone https://github.com/libming/libming.git
cd libming
git checkout 04aee5
cd ..

# cyclonedds
git clone https://github.com/eclipse-cyclonedds/cyclonedds.git
cd cyclonedds
git checkout 53cf7c
cd ..
