#!/bin/bash

echo "start benchmark in docker"
export ROUTER_NODE=$PREFILL_HEAD_NODE
export ROUTER_NODE_IP=$PREFILL_HEAD_NODE_IP
echo "make sure you have launched router on the ROUTER_NODE($ROUTER_NODE)"

# 定义数据集路径
DATASET_DIR="${WORKSPACE}/../datasets"
DATASET_FILE="${DATASET_DIR}/ShareGPT_V3_unfiltered_cleaned_split.json"

# 检查文件是否存在
#if [[ ! -f "$DATASET_FILE" ]]; then
#echo "Dataset file not found at $DATASET_FILE, downloading..."
#mkdir -p "$DATASET_DIR"
#wget -O "$DATASET_FILE" \
#	"https://huggingface.co/datasets/anon8231489123/ShareGPT_Vicuna_unfiltered/resolve/main/ShareGPT_V3_unfiltered_cleaned_split.json"
#echo "Dataset downloaded successfully to $DATASET_FILE"
#else
#echo "Using existing dataset file at $DATASET_FILE"
#fi
curl http://$ROUTER_NODE:7000/v1/chat/completions \
  -H "Content-Type: application/json" \
  -d '{
    "model": "deepseek-r1",
    "messages": [
      {"role": "user", "content": "Hello, where is the capital city of China?"}
    ],
    "max_tokens": 32
  }'
#python3 -m sglang.bench_one_batch_server  \
#	--dataset-path "$DATASET_FILE" \
#	--model-path /lustre/models/deepseek-r1-0528-fp4-v2 \
#	--base-url http://$ROUTER_NODE_IP:7000  \
#	--batch-size 1024  \
#	--input-len 1000 \
#	--output-len 1000 \
#	--tokenizer-path /lustre/models/deepseek-r1-0528-fp4-v2 \
#	--skip-warmup

# --batch-size 73728   \ # 270336, 135168, 36864, 73728, 147456, 294912
# --model-path /lustre/models/deepseek-r1-0528-fp4-v2 \
