#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
VENDORS_DIR="${ROOT_DIR}/vendors"

if [[ "$(uname -s)" != "Darwin" ]]; then
    echo "WARNING: This script is tailored for macOS (detected $(uname -s)). Continuing anyway..."
fi

mkdir -p "${VENDORS_DIR}"

echo "============================================================================"
echo "Installing NoxTasks dependencies (macOS) into:"
echo "  ${VENDORS_DIR}"
echo "============================================================================"

# ----------------------------------------------------------------------------
# 1. Taskflow (header-only library)
# ----------------------------------------------------------------------------
TASKFLOW_DIR="${VENDORS_DIR}/taskflow"

if [[ ! -f "${TASKFLOW_DIR}/taskflow/taskflow.hpp" ]]; then
    echo "[1/1] Cloning Taskflow into \"${TASKFLOW_DIR}\"..."
    rm -rf "${TASKFLOW_DIR}"
    git clone --depth 1 https://github.com/taskflow/taskflow.git "${TASKFLOW_DIR}"
else
    echo "[1/1] Taskflow already present in \"${TASKFLOW_DIR}\", skipping clone."
fi

echo
echo "All NoxTasks dependencies are ready in \"${VENDORS_DIR}\"."
