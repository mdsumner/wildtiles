#!/bin/bash
#SBATCH --job-name=wildtiles-backfill
#SBATCH --account=pawsey1362
#SBATCH --partition=work
#SBATCH --time=14:00:00
#SBATCH --cpus-per-task=128
#SBATCH --mem=220G
#
# The only submittable file: resources live here, versioned, nothing
# typed at submit time. Workers default to the allocated CPUs.
#     sbatch jobs/backfill.sbatch

export WILDTILES_WORKERS=${WILDTILES_WORKERS:-${SLURM_CPUS_PER_TASK:-32}}
exec bash "$HOME/wildtiles-ops/run.sh"
