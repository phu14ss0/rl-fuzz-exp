#!/bin/bash

# Arg1 : Time limitation
# Arg2 : Target program name
# Arg3 : Command line arguments for the target program
# Prerequisites: './seed' contains initial seed corpus.

timeout $1 /fuzzer/afl/afl-fuzz -m none -i seed -o /output -- /benchmark/bin/afl/$2 $3 > afl.stdout
