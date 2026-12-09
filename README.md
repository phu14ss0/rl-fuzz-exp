# RL Fuzzing coverage experiment
Experimental setup repository for coverage-based fuzzing

## SLOPT Thompson Sampling prior

Set `SLOPT_TS_ALPHA` and `SLOPT_TS_BETA` before starting a SLOPT experiment:

```sh
SLOPT_TS_ALPHA=2.0 SLOPT_TS_BETA=3.0 python3 scripts/run_experiment.py slopt <timelimit> <iters> <outdir name>
```

The values are passed to each SLOPT container and recorded in `fuzz.log`. They
must be positive finite numbers. If omitted, each defaults to `1.0`, preserving
the previous Beta(1, 1) prior. For an arm with `r` rewards in `n` selections,
Thompson Sampling draws from `Beta(r + alpha, n - r + beta)`.

## How to use this repository
### 1. Build experiment container
```sh
./build.sh
```

### 2. Run experiment
```sh
python3 ./scripts/run_experiment.py <fuzzer> <timelimit> <iters> <outdir name>
```
e.g: `python3 ./scripts/run_experiment.py aflpp 3600 5 aflpp_1hr_5iter`
*support fuzzers*
- AFL++(Baseline)
- SLOPT
- SLOPT + Seed scheduling

### 3. Analyze coverage data
```sh
python3 ./scripts/parse_result.py <outdir path> <cov. plot unit>
```
e.g: `python3 ./scripts/parse_result.py ./scripts/output/aflpp_1hr_5iter 10m`