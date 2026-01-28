#!/bin/bash

ROCHPL_ROOT=$(pwd)

source ../setup-run-env.sh
if [ -f ../profiler-injector.sh ]; then
    source ../profiler-injector.sh
fi

srun -A csc688 -t10 -N1 -c7 -n8 --gpu-bind=closest $ROCHPL_ROOT/install/bin/rochpl -P 1 -Q 8 -N 245760