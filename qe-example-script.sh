#!/bin/bash

#SBATCH --job-name=qe-example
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

# See section on Examples here:
# https://www.quantum-espresso.org/Doc/user_guide/node15.html
WORKDIR=./q-e-qe-7.6/PW/examples
cd "$WORKDIR"

# if you want to run in parallel, change these two parameters:
# PARA_PREFIX="srun"
# PARA_POSTFIX=""
# in:
# ./q-e-qe-7.6/environment_variables

./run_all_examples

