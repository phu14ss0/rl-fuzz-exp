#!/bin/bash

# Arg1 : Time limitation
# Arg2 : Target program name
# Arg3 : Command line arguments for the target program
# Arg4 : Input file name in the command line argument (if empty, it's STDIN)
# Prerequisites: './seed' contains initial seed corpus.

if [ -n "$4" ]; then
  timeout "$1" /fuzzer/afl/afl-fuzz -m none -i seed -o /output -f $4 -- /benchmark/bin/afl/$2 $3 > afl.stdout
else
  timeout "$1" /fuzzer/afl/afl-fuzz -m none -i seed -o /output -- /benchmark/bin/afl/$2 > afl.stdout
fi

/workspace/fuzzer-script/replay_testcase.py "/benchmark/bin/cov/$2" "$3" "$4" \
  "/output/tc_birth.csv" "/output/coverage.txt"
