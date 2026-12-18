#!/usr/bin/env bash
# Stop the Qwen4-35B-A3B FP8 vLLM stack started by start.sh.
#
# Inverse of start.sh: `docker compose down` sends SIGTERM (compose.yaml sets
# stop_grace_period: 60s so vLLM can shut down cleanly), then removes the
# container. Bind-mounted caches (HF weights under HF_CACHE, kernel caches
# under KERNEL_CACHE) are host directories and are kept for the next start.
#
# Want the container kept around for a faster restart? Swap
# `docker compose down` for `docker compose stop` below.
set -euo pipefail
cd "$(dirname "$0")"

if [ -z "$(docker compose ps -q --all vllm)" ]; then
  echo "stop.sh: no qwen4-35b-fp8-spark/vllm container found; nothing to stop."
  exit 0
fi

docker compose down

echo
echo "stop.sh: vLLM stack stopped and container removed. Restart with ./start.sh"
