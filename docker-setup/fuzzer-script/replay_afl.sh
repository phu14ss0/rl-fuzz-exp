#!/bin/bash

# Arg1 : Target program name
# Arg2 : Command line arguments for the target program

/workspace/fuzzer-script/replay_testcase.py "/benchmark/bin/cov/$1" "$2" "/output/tc_birth.csv" "/output/coverage.txt"
