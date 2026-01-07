#!/usr/bin/env python3

import sys, os


def merge_csv(src1, src2, dst):
    if not os.path.exists(src1):
        print("[*] There is no file %s" % src1)
        exit(1)

    if not os.path.exists(src2):
        print("[*] There is no file %s" % src2)
        exit(1)

    f1 = open(src1, "r")
    lines1 = f1.readlines()
    f1.close()

    f2 = open(src2, "r")
    lines2 = f2.readlines()
    f2.close()

    output_lines = lines1 + lines2
    output_lines.sort(key=lambda s: int(s.split('",')[1]))
    f_out = open(dst, "w")
    for line in output_lines:
        f_out.write(line)
    f_out.close()


if __name__ == "__main__":
    if len(sys.argv) != 4:
        print("Usage: %s <src CSV 1> <src CSV 2> <output CSV>" % sys.argv[0])
        sys.exit(1)

    merge_csv(sys.argv[1], sys.argv[2], sys.argv[3])
