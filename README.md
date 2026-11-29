# coverage-experiment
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
