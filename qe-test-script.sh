#!/bin/bash

#SBATCH --job-name=qe-test
#SBATCH --partition=compute
#SBATCH --account=innovation
#SBATCH --time=04:00:00
#SBATCH --ntasks=4
#SBATCH --cpus-per-task=1
#SBATCH --mem-per-cpu=1GB

# find your account with:
# sacctmgr list -sp user $USER

module load 2026 cpu openmpi
module load 2026 cpu openblas
module load 2026 cpu fftw
export CPATH=$FFTW_ROOT/include:$CPATH

WORKDIR=./q-e-qe-7.6/test-suite
cd "$WORKDIR"

# Do not use srun here. The tests will fail and tell you not to
make clean
make run-tests \
    >  qe_test_output.log

