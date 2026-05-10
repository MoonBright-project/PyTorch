#!/usr/bin/env bash
# Source this file before running PyTorch workloads that should use the
# PageMold-enabled PyTorch build and the pagemoldAsync allocator.

export PAGEMOLD_ROOT="${PAGEMOLD_ROOT:-/home/zhangyangyu/moonbright_workspace/PageMold}"
export PAGEMOLD_PYTORCH_ROOT="${PAGEMOLD_PYTORCH_ROOT:-/home/zhangyangyu/moonbright_workspace/pytorch}"

export PYTHONPATH="${PAGEMOLD_PYTORCH_ROOT}/build/lib.linux-x86_64-cpython-311:${PAGEMOLD_PYTORCH_ROOT}${PYTHONPATH:+:${PYTHONPATH}}"
export LD_LIBRARY_PATH="${PAGEMOLD_PYTORCH_ROOT}/build/lib:${PAGEMOLD_ROOT}/build/workspace_expand/pytorch/allocator${LD_LIBRARY_PATH:+:${LD_LIBRARY_PATH}}"
export PYTORCH_CUDA_ALLOC_CONF="${PYTORCH_CUDA_ALLOC_CONF:-backend:pagemoldAsync}"

