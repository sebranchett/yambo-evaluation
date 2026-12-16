#!/bin/bash

bash ./00_fetch_sources.sh
task1=$(sbatch --parsable                               --partition=gpu-a100-small --gpus-per-task=1 --account=research-as-cheme 01_configure.slurm)
task2=$(sbatch --parsable --dependency=aftercorr:$task1 --partition=gpu-a100-small --gpus-per-task=1 --account=research-as-cheme 02_make_ext_libs.slurm)
task3=$(sbatch --parsable --dependency=aftercorr:$task2 --partition=gpu-a100-small --gpus-per-task=1 --account=research-as-cheme 03_make_core.slurm)
task4=$(sbatch --parsable --dependency=aftercorr:$task3 --partition=gpu-a100-small --gpus-per-task=1 --account=research-as-cheme 04_check.slurm)
