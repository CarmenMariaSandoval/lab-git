#!/bin/bash
#SBATCH -p hpc-bio-mendel
#SBATCH --chdir=/home/alumno15/Lab3/lab-git
#SBATCH -J filecut
#SBATCH --ntasks=4
#SBATCH --cpus-per-task=1

echo "Maquina: $(hostname)     Tareas reservadas: $SLURM_NTASKS"

echo "===== Antes de cortar ====="
ls -l *.fastq

echo "===== Cortando los 4 ficheros en paralelo ====="
time {
    for f in *.fastq
    do
        srun -n 1 --exclusive ./file-cut.sh "$f" &
    done
    wait
}

echo "===== Despues de cortar ====="
ls -l *.fastq
