#!/bin/bash
#SBATCH --job-name=yambo-check
#SBATCH --partition=compute
#SBATCH --time=00:10:00
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --gpus-per-task=1
#SBATCH --mem-per-cpu=1GB
#SBATCH --account=innovation
#SBATCH --output=%x-%j.out

# find your account with:
# sacctmgr list -sp user $USER

nproc=${SLURM_CPUS_PER_TASK}

if [[ "$SLURM_JOB_PARTITION" == *gpu* ]]; then
    putype="gpu"
else
    putype="cpu"
fi

module purge
module load 2026 compilers gcc
if [[ "$putype" == "cpu" ]]; then
    module load 2026 $putype openmpi
    module load 2026 $putype openblas
    module load 2026 $putype fftw
    export CPATH=$FFTW_ROOT/include:$CPATH
else
    module load 2026 $putype nvhpc  # /25.7
    export OPAL_PREFIX="/apps/generic/hpc_sdk/Linux_x86_64/25.7/comm_libs/12.9/hpcx/hpcx-2.22.1/ompi"
    export PATH="$OPAL_PREFIX/bin:$PATH"
    export LD_LIBRARY_PATH="$OPAL_PREFIX/lib:$LD_LIBRARY_PATH"
fi

YAMBO_VERSION=5.3.0
YAMBODIR=${PWD}/yambo-$YAMBO_VERSION
# add yambo path:
export PATH=$PATH:$YAMBODIR/bin
export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$YAMBODIR/lib

cd "$YAMBODIR"

srun yambo --version &>  check_output.log
srun echo "-o0o-"     >> check_output.log
srun p2y   --version &>> check_output.log
srun echo "-o0o-"     >> check_output.log
srun yambo           &>> check_output.log
cat check_output.log
echo FINISHED
