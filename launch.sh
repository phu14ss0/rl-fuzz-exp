#!/bin/bash
docker run --privileged --rm -itd --security-opt seccomp=unconfined cfuzz
