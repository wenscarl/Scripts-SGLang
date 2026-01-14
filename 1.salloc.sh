#!/bin/bash
PARTITION=${PARTITION:-"batch-copper"}
export WORLD_SIZE=14
SLURM_ACCOUNT=${SLURM_ACCOUNT:-"nvidia"}
JOB_NAME=${JOB_NAME:-"sfscript"}
salloc -A ${SLURM_ACCOUNT} -J ${JOB_NAME}  --gpus-per-node=4 -p ${PARTITION} -N ${WORLD_SIZE} --segment=${WORLD_SIZE} --exclusive --mem 0 --time 4:00:00
