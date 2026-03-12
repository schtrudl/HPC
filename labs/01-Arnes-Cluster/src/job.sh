#!/bin/bash

#SBATCH --reservation=fri
#SBATCH --partition=all
#SBATCH --job-name=my_first_job
#SBATCH --ntasks=4
# hh:mm:ss
# default: 00:30:00, limit 2D
#SBATCH --time=00:01:00
# default: 2000MB
#SBATCH --mem-per-cpu=100MB
# gre v isti folder, ampak rabš pa refresh v VSCode
# privzeto že sam neki nardi
#SBATCH --output=job-output.log

# one can check default using `scontrol show partition`
# `scontrol show node wn201`

srun 

# chunking so task array idx: https://slurm.schedmd.com/sbatch.html#SECTION_OUTPUT-ENVIRONMENT-VARIABLES
# https://slurm.schedmd.com/pdfs/summary.pdf
# al pa --ntasks=1 --num-cpus-per-task=8 da sam delaš multithreading

# /d/hpc/projects/FRI naj bi mel nekaj placa lahko še zase