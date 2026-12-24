#!/usr/bin/env bash
# Run after sourcing the environment created by lean/tools/bootstrap.sh.
set -euo pipefail
umask 077
cd "$(dirname "$0")/.."
if [[ $# != 1 || ! "$1" =~ ^(smoke|full|resume)$ ]]; then
    echo "Usage: bash verification/run.sh smoke|full|resume" >&2
    exit 2
fi
test "$(uname -sm)" = "Linux x86_64"
: "${F38_PACKAGES:?Source the dependency env.sh first}"
: "${LEAN4CHECKER:?}" "${LEAN4EXPORT:?}" "${NANODA:?}"
ulimit -s 262144
unset LEAN_PATH LEAN_SRC_PATH PYTHONOPTIMIZE
export LEAN_NUM_THREADS=1 RUST_MIN_STACK=268435456 PYTHONDONTWRITEBYTECODE=1
export LEAN_SYSROOT="$(lean --print-prefix)"
test "$(lean --githash)" = 6caaee842e9495688c1567e78c0e68dbb96942aa
test "$(git -C "$F38_PACKAGES/mathlib" rev-parse HEAD)" = c44e0c8ee63ca166450922a373c7409c5d26b00b
sha256sum --quiet -c provenance/PROOF_FILES.sha256
sha256sum --quiet -c provenance/EXECUTION_INPUTS.sha256
python3 -IBu verification/run.py "$1"
