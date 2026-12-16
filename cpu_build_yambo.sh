#!/bin/bash

bash ./00_fetch_sources.sh
task1=$(sbatch --parsable                               01_configure.slurm)
task2=$(sbatch --parsable --dependency=aftercorr:$task1 02_make_ext_libs.slurm)
task3=$(sbatch --parsable --dependency=aftercorr:$task2 03_make_core.slurm)
task4=$(sbatch --parsable --dependency=aftercorr:$task3 04_check.slurm)
