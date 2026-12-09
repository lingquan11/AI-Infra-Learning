#!/usr/bin/env bash
# Build (incremental) and run one SGEMM version: ./run.sh <version> <n>
set -euo pipefail
cd "$(dirname "$0")"

if ! command -v nvcc >/dev/null 2>&1 && [ -x /usr/local/cuda/bin/nvcc ]; then
    export PATH="/usr/local/cuda/bin:$PATH"
fi

cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build -j
exec ./build/sgemm "$@"
