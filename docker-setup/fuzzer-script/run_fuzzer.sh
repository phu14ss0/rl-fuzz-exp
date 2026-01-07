#!/bin/bash

if [ $# -ne 5 ]; then
    echo "Usage: $0 <fuzzer> <timelimit> <prog> <seed> <cmdline>"
    exit 1
fi

# Prepare a fresh environment
rm -rf /output/*
rm -rf /box/*
cd /box

# TODO: Try removing these options later.
export AFL_NO_AFFINITY=1
export AFL_SKIP_CRASHES=1

date "+%s%3N" > "/output/start.txt"
cp -r /benchmark/seed/$4 ./seed
/workspace/fuzzer-script/run_$1.sh $2 $3 "$5"

/workspace/fuzzer-script/replay_$1.sh $3 "$5"
