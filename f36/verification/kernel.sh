#!/usr/bin/env bash
set -euo pipefail
unset LEAN_PATH LEAN_SRC_PATH LEAN_SYSROOT PYTHONOPTIMIZE PYTHONPATH
export LEAN_NUM_THREADS=1 PYTHONDONTWRITEBYTECODE=1 GIT_OPTIONAL_LOCKS=0
ulimit -Ss 262144
root=$(cd "$(dirname "$0")/.." && pwd -P)
cd "$root"
[[ $(uname -sm) == 'Linux x86_64' ]]
python3 -c 'import sys, psutil; assert sys.version_info >= (3,11)'
sha256sum --check --quiet provenance/EXECUTION_INPUTS.sha256
dest="$root/.verification/deps"
project="$root/lean"
if [[ -x "$dest/lean-4.19.0-linux/bin/lean" ]]; then
    export PATH="$dest/lean-4.19.0-linux/bin:$PATH"
fi
test "$(lean --githash)" = 6caaee842e9495688c1567e78c0e68dbb96942aa
export ZIMIN_KERNEL_TOOLS="${ZIMIN_KERNEL_TOOLS:-$dest/tools}"
export F36_PACKAGES="${F36_PACKAGES:-$dest/packages}"
python3 -B verification/run.py kernel
sha256sum --check --quiet provenance/EXECUTION_INPUTS.sha256
