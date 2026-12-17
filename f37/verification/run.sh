#!/usr/bin/env bash
# Execute from any directory. Dependency setup is separate from proof verification.
set -euo pipefail
umask 077
cd "$(dirname "$0")/.."
if [[ $(uname -sm) != "Linux x86_64" ]]; then echo "Use Linux x86-64" >&2; exit 2; fi
if [[ $# != 1 || ! "$1" =~ ^(smoke|full|resume|verify)$ ]]; then
    echo 'Usage: bash verification/run.sh smoke|full|resume|verify' >&2
    exit 2
fi
unset LEAN_PATH LEAN_SRC_PATH LEAN_SYSROOT PYTHONOPTIMIZE PYTHONPATH F37_STOP F37_DEADLINE
ulimit -s 262144
export LEAN_NUM_THREADS=1 PYTHONDONTWRITEBYTECODE=1 RUST_MIN_STACK=268435456
if [[ -z "${F37_INFRA:-}" ]]; then
    source "$PWD/.deps/env.sh"
fi
python3 -I -B verification/run.py "$1"
