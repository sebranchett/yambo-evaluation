#!/bin/bash

#SBATCH --job-name=yambo-config
#SBATCH --partition=compute
#SBATCH --account=innovation
#SBATCH --time=00:10:00
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem-per-cpu=1GB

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

srun ./configure \
    --enable-hdf5-par-io \
    --enable-slepc-linalg \
    --enable-open-mp \
    --with-mpi-path=$OPENMPI_ROOT \
    --with-blas-libs="-L${OPENBLAS_ROOT}/lib -lopenblas" \
    --with-fft-path=$FFTW_ROOT \
    > config_output_continued.log

# second time do not:   --with-hdf5-path=$HDF5_ROOT \
# second time do not:   --with-netcdf-path=$NETCDF_C_ROOT \
# second time do not:   --with-netcdff-path=$NETCDF_FORTRAN_ROOT \
