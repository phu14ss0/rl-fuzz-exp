#!/usr/bin/env python3
import sys, os
from utils import *

COVERAGE_LOG_NAME = "coverage.txt"


# Compute the average of code coverage at time point 't' second.
def compute_cov_at(outdir, iter_cnt, bench_name, t):
    line_sum = 0
    line_min = 0
    line_max = 0
    branch_sum = 0
    branch_min = 0
    branch_max = 0
    for i in range(0, iter_cnt):
        bench_dir = os.path.join(outdir, "%s-%d" % (bench_name, i))
        cov_path = os.path.join(bench_dir, COVERAGE_LOG_NAME)
        f = open(cov_path)
        lines = f.readlines()
        f.close()
        cur_line = 0
        cur_branch = 0
        for line in lines:
            tokens = line.split('",')[1].split(",")
            elapsed = int(tokens[0])
            line = int(tokens[1].split("/")[0])
            branch = int(tokens[2].split("/")[0])
            if elapsed > t:
                break
            cur_line = line
            cur_branch = branch

        line_sum += cur_line
        if line_min == 0 or cur_line < line_min:
            line_min = cur_line
        if cur_line > line_max:
            line_max = cur_line

        branch_sum += cur_branch
        if branch_min == 0 or cur_branch < branch_min:
            branch_min = cur_branch
        if cur_branch > branch_max:
            branch_max = cur_branch

    line_avg = line_sum / iter_cnt
    branch_avg = branch_sum / iter_cnt
    return (line_avg, line_min, line_max), (branch_avg, branch_min, branch_max)


def plot_coverage(outdir, plot_unit, timelimit, iter_cnt, bench_name):
    for t in range(0, timelimit + 1, plot_unit):
        line_cov, branch_cov = compute_cov_at(outdir, iter_cnt, bench_name, t)
        line_str = "%d (%d ~ %d)" % line_cov
        branch_str = "%d (%d ~ %d)" % branch_cov
        print("%d sec: %s lines, %s branches" % (t, line_str, branch_str))


def parse_each_bench(outdir, plot_unit, timelimit, iter_cnt):
    done_benchmarks = []
    for dirname in os.listdir(outdir):
        if dirname == FUZZ_LOG_NAME:
            continue
        bench_name = "".join(dirname.split("-")[:-1])
        if bench_name in done_benchmarks:
            continue
        print("[*] Plotting avg. coverage for %s" % bench_name)
        plot_coverage(outdir, plot_unit, timelimit, iter_cnt, bench_name)
        print("===================================")
        done_benchmarks.append(bench_name)


def main():
    if len(sys.argv) != 3:
        print("Usage: %s <outdir path> <cov. plot unit>" % sys.argv[0])
        exit(1)
    outdir = sys.argv[1]
    plot_unit = convert_unit(sys.argv[2])
    _, timelimit, iter_cnt = check_fuzzlog(outdir)
    parse_each_bench(outdir, plot_unit, timelimit, iter_cnt)


if __name__ == "__main__":
    main()
