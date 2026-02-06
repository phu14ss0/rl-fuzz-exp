#!/bin/bash

mkdir /benchmark/src
cd /benchmark/src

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
git checkout ming-0_4_7
cd ..

# cyclonedds
git clone https://github.com/eclipse-cyclonedds/cyclonedds.git
cd cyclonedds
git checkout 53cf7c
cd ..

# WavPack
git clone https://github.com/dbry/WavPack.git
cd WavPack
git checkout 36b08d
cd ..

# libpcap
wget https://github.com/the-tcpdump-group/libpcap/archive/refs/tags/libpcap-1.9.0.tar.gz || exit 1
tar -xf libpcap-1.9.0.tar.gz
rm libpcap-1.9.0.tar.gz
mv libpcap-libpcap-1.9.0 libpcap-1.9.0

# tcpdump
git clone https://github.com/the-tcpdump-group/tcpdump.git || exit 1
cd tcpdump
git checkout 465a8f
cd ..

# nasm
wget -O "nasm-2.15.05.tar.xz" "https://www.nasm.us/pub/nasm/releasebuilds/2.15.05/nasm-2.15.05.tar.xz"
tar -xf nasm-2.15.05.tar.xz
rm nasm-2.15.05.tar.xz
mv nasm-2.15.05 nasm

# libncurses-6.4
wget "https://invisible-mirror.net/archives/ncurses/ncurses-6.4.tar.gz"
tar -xzf ncurses-6.4.tar.gz
rm ncurses-6.4.tar.gz
mv ncurses-6.4 libncurses