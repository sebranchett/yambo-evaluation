#!/bin/bash

#SBATCH --job-name=yambo-check
#SBATCH --partition=compute
#SBATCH --account=innovation
#SBATCH --time=00:10:00
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem-per-cpu=1GB

# find your account with:
# sacctmgr list -sp user $USER

module load 2026 cpu openmpi
module load 2026 cpu openblas
module load 2026 cpu fftw
export CPATH=$FFTW_ROOT/include:$CPATH
module load 2026 cpu hdf5  # adds path to LD_LIBRARY_PATH
module load 2026 cpu netcdf-c  # adds path to LD_LIBRARY_PATH
module load 2026 cpu netcdf-fortran  # adds path to LD_LIBRARY_PATH

YAMBODIR=${PWD}/yambo-5.3.0
# add yambo path:
export PATH=$PATH:$YAMBODIR/bin
export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$YAMBODIR/lib

cd "$YAMBODIR"

srun yambo --version &>  check_output.log
srun echo "-o0o-"     >> check_output.log
srun p2y   --version &>> check_output.log
srun echo "-o0o-"     >> check_output.log
srun yambo           &>> check_output.log

