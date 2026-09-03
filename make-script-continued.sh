#!/bin/bash

#SBATCH --job-name=yambo-make
#SBATCH --partition=compute
#SBATCH --account=innovation
#SBATCH --time=04:00:00
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem-per-cpu=3900MB

# find your account with:
# sacctmgr list -sp user $USER

module load 2026 compilers gcc
module load 2026 cpu autoconf
module load 2026 cpu automake
module load 2026 cpu libtool
module load 2026 cpu openmpi
module load 2026 cpu openblas
module load 2026 cpu fftw
export CPATH=$FFTW_ROOT/include:$CPATH
# second time do not: module load 2026 cpu hdf5
# second time do not: module load 2026 cpu netcdf-c
# second time do not: module load 2026 cpu netcdf-fortran

WORKDIR=./yambo-5.3.0
cd "$WORKDIR"

# second time do not: srun make clean > make_output.log
srun make core > make_output_continued.log

