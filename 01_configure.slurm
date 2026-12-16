#!/bin/bash
#SBATCH --job-name=yambo-conf
#SBATCH --partition=compute
#SBATCH --time=00:10:00
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --gpus-per-task=1
#SBATCH --mem-per-cpu=1000M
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
    module load 2026 $putype nvhpc  # /25.7
    NVROOT=$(cd "$(dirname "$(which nvfortran)")/../.." && pwd)
    CUDA_RUNTIME=$(ls "$NVROOT/cuda" | grep -E '^[0-9]+\.[0-9]+$')
fi
module load 2026 $putype autoconf
module load 2026 $putype automake
module load 2026 $putype libtool

umask 022

YAMBO_VERSION=5.3.0
PROJ=${PWD}/yambo-$YAMBO_VERSION

cd $PROJ
if [[ "$putype" == "gpu" ]]; then
  conf=(
      MPIFC=mpif90 MPICC=mpicc FC=nvfortran F77=nvfortran
      CPP="cpp -E" FPP="nvfortran -Mpreprocess -E" F90SUFFIX=".f90"
      --enable-cuda-fortran
      --with-cuda-cc=80
      --with-cuda-runtime="$CUDA_RUNTIME"
  )
else
  conf=(
      --with-mpi-path=$OPENMPI_ROOT
      --with-blas-libs="-L${OPENBLAS_ROOT}/lib -lopenblas"
      --with-fft-path=$FFTW_ROOT
  )
fi
conf+=(
      --enable-hdf5-par-io
      --enable-slepc-linalg
      --enable-open-mp
      --enable-memory-profile
      --enable-time-profile
)

./configure "${conf[@]}" 2>&1
echo FINISHED
