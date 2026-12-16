#!/bin/bash
#SBATCH --job-name=yambo-ext
#SBATCH --partition=compute
#SBATCH --time=04:00:00
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=2
#SBATCH --gpus-per-task=1
#SBATCH --mem-per-cpu=1500M
#SBATCH --account=innovation
#SBATCH --output=%x-%j.out

nproc=${SLURM_CPUS_PER_TASK}

if [[ "$SLURM_JOB_PARTITION" == *gpu* ]]; then
    putype="gpu"
else
    putype="cpu"
fi

module purge
if [[ "$putype" == "cpu" ]]; then
    module load 2026 compilers gcc
    module load 2026 $putype openmpi
    module load 2026 $putype openblas
    module load 2026 $putype fftw
    export CPATH=$FFTW_ROOT/include:$CPATH
else
    module load 2026 compilers gcc  # also needed here
    module load 2026 $putype nvhpc  # /25.7
fi

module load 2026 $putype autoconf
module load 2026 $putype automake
module load 2026 $putype libtool

umask 022

YAMBO_VERSION=5.3.0
PROJ=${PWD}/yambo-$YAMBO_VERSION

echo START MAKE EXT LIBS
cd $PROJ
make -j "$nproc" ext-libs > make_ext.out 2>&1
echo FINISHED
