#!/bin/bash

mkdir /benchmark/src
cd /benchmark/src

# binutil
wget https://ftp.gnu.org/gnu/binutils/binutils-2.37.tar.gz || exit 1
tar -xf binutils-2.37.tar.gz
rm binutils-2.37.tar.gz
mv binutils-2.37 binutils
