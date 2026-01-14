#!/bin/bash
#SBATCH --nodes=2
#SBATCH --ntasks=2
#SBATCH --ntasks-per-node=1
export WORKSPACE=$(realpath "$PWD")
mkdir -p ${WORKSPACE}/../logs

source ${WORKSPACE}/../env/node_list_env.sh
#export SGLANG_DOCKER_IMAGE=${WORKSPACE}/../docker/sglang:nightly-dev-20251121-c56fc424.sqsh
# export SGLANG_DOCKER_IMAGE=${WORKSPACE}/../docker/lmsysorg+sglang+v0.5.5.post2.sqsh
export SGLANG_DOCKER_IMAGE=/mnt/lustre01/users/slurm-shared/ishan/lmsysorg+sglang+v0.5.5.post2.sqsh

export ENROOT_MOUNT_HOME=no
echo "PREFILL_NODE_LIST=$PREFILL_NODE_LIST"
echo "PREFILL_HEAD_NODE=$PREFILL_HEAD_NODE"
srun --jobid 1818 --mpi=pmix --ntasks=2 --nodes=2 --overlap --nodelist=${PREFILL_NODE_LIST} \
--container-mounts /mnt/lustre01:/lustre \
--container-image=${SGLANG_DOCKER_IMAGE} \
--container-workdir="/lustre/users/slurm-shared/shuw/temp/Scripts-SGLang" \
bash /lustre/users/slurm-shared/shuw/temp/Scripts-SGLang/launch_server_in_docker_fp4.sh prefill

#--container-mounts /lustre:/lustre \
#  \	
