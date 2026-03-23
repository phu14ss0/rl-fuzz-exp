#!/bin/bash

# Arg1 : Time limitation
# Arg2 : Target program name
# Arg3 : Command line arguments for the target program
# Arg4 : Input file name in the command line argument (if empty, it's STDIN)
# Prerequisites: './seed' contains initial seed corpus.

INPUT_OPTION=""
if [ -n "$4" ]; then
  INPUT_OPTION="-f $4"
fi
timeout "$1" /fuzzer/aflpp/afl-fuzz -m none -i seed -o /output $INPUT_OPTION -- /benchmark/bin/aflpp/$2 $3 > aflpp.stdout

# Generate tc_birth.csv from AFL++ queue metadata.
# AFL++ queue filenames contain 'time:<ms>' field indicating elapsed ms since start.
python3 -c "
import os, re

queue_dir = '/output/default/queue'
entries = []
for fname in sorted(os.listdir(queue_dir)):
    fpath = os.path.join(queue_dir, fname)
    if not os.path.isfile(fpath):
        continue
    m = re.search(r'time:(\d+)', fname)
    if m:
        elapsed_ms = int(m.group(1))
        elapsed_sec = elapsed_ms // 1000
        entries.append((fpath, elapsed_sec))

entries.sort(key=lambda x: x[1])

with open('/output/tc_birth.csv', 'w') as f:
    for path, elapsed in entries:
        f.write('\"%s\",%d\n' % (path, elapsed))
"

/workspace/fuzzer-script/replay_testcase.py "/benchmark/bin/cov/$2" "$3" "$4" \
  "/output/tc_birth.csv" "/output/coverage.txt"
