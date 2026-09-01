#!/bin/bash

#SBATCH --job-name=qe-make
#SBATCH --partition=compute
#SBATCH --account=innovation
#SBATCH --time=01:00:00
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem-per-cpu=1GB

# find your account with:
# sacctmgr list -sp user $USER

module load 2026 compilers gcc
module load 2026 cpu openmpi
module load 2026 cpu openblas
module load 2026 cpu fftw
export CPATH=$FFTW_ROOT/include:$CPATH

WORKDIR=./q-e-qe-7.6
cd "$WORKDIR"

# srun make clean \
#     >  qe_make_output.log
srun make all \
    >  qe_make_output.log

