#!/bin/bash
docker run --privileged --rm -it --security-opt seccomp=unconfined rl-fuzz-exp
