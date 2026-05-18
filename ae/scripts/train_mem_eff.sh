#!/usr/bin/env bash
# OSDI'26 AE — Claim C3: training-memory defragmentation (DenseNet).
#
# Usage:
#   bash ae/scripts/train_mem_eff.sh [extra args forwarded to train_densenet_basic.py]
#
# Env:
#   TRAIN_DIR  Directory containing train_densenet_basic.py. Defaults to the
#              cnn_train workload bundled with the OSDI-26 AE harness.
set -euo pipefail

TRAIN_DIR="${TRAIN_DIR:-/home/zhangyangyu/moonbright_workspace/osdi-ae/eval/training/cnn_train}"
cd "${TRAIN_DIR}"
exec python3 train_densenet_basic.py "$@"
