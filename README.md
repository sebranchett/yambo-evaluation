# Getting Quantum Espresso and Yambo to work for evaluation purposes

## DelftBlue
DelftBlue instructions [here](https://doc.dhpc.tudelft.nl/delftblue/crash-course/).

### Quantum Espresso
Quantum Espresso installation instructions [here](https://www.quantum-espresso.org/Doc/user_guide/user_guide.html). Version 7.6.

I downloaded the 7.6 zip from [here](https://gitlab.com/QEF/q-e/-/releases/), but it would be better to register and download.

This script unzips `q-e-qe-7.6.tar.gz` as a batch job:
```
qe-tar-script.sh
```
The unzipped git repository contains sub-modules that need to be initialised.
```
cd ./q-e-qe-7.6/external
./initialize_external_repos.sh  # needs internet
cd ../..
```
Then run these scripts:
```
qe-config-script.sh  # to configure the installation
qe-make-script.sh  # to compile the code
qe-test-script.sh  # to run the tests
qe-example-script.sh  # to run the examples
```
> [!NOTE]
> If you want to run the examples in parallel, you need to edit the file: `q-e-qe-7.6/environment_variables` and change the lines defining `PARA_PREFIX` and `PARA_POSTFIX`:
>
> `PARA_PREFIX="srun"`
>
> `PARA_POSTFIX=""`

### Yambo
Yambo installation instructions [here](https://www.yambo-code.eu/wiki/index.php/Installation). You can download the software [here](https://github.com/yambo-code/yambo/wiki/Releases-%28tar.gz-format%29). Version tested: 5.3.0.

Run the first script on a login node. Login nodes have access to the internet. This is necessary to download the Yambo software and the external libraries that Yambo depends on:
```bash
./00_fetch_sources.sh
```
Run 4 scripts for cpu version:
```bash
sbatch 01_configure.slurm  # to configure installation
sbatch 02_make_ext_libs.slurm  # to compile Yambo external library dependencies
sbatch 03_make_core.slurm  # to compile Yambo
sbatch 04_check.slurm  # to check Yambo has been installed
```
Run 4 scripts for gpu-a100-small/gpu-a100 version:
```bash
sbatch --partition=gpu-a100-small --gpus-per-task=1 --account=research-as-cheme 01_configure.slurm  # to configure installation
sbatch --partition=gpu-a100-small --gpus-per-task=1 --account=research-as-cheme 02_make_ext_libs.slurm  # to compile Yambo external library dependencies
sbatch --partition=gpu-a100-small --gpus-per-task=1 --account=research-as-cheme 03_make_core.slurm  # to compile Yambo
sbatch --partition=gpu-a100-small --gpus-per-task=1 --account=research-as-cheme 04_check.slurm  # to check Yambo has been installed
```

As explained in the Yambo installation instructions, successful output includes:
```
Cannot access CORE database (SAVE/*db1 and/or SAVE/*wf)
```
See also the convenience scripts `cpu_build_yambo.sh` and `gpu_build_yambo.sh`.


Check, correct and copy/move the module files.


You can test the installation further with `Si-tutorial.sh` which reproduces the Yambo [GW on bulk silicon tutorial](https://www.yambo-code.eu/wiki/index.php/Silicon) and `LiF-tutorial.sh` which reproduces the Yambo [BSE in lithium-floride tutorial](https://www.yambo-code.eu/wiki/index.php/LiF). Untar the `-reset.tar.gz' before starting.
