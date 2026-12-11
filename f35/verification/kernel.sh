#!/usr/bin/env bash
# Check the proof objects built in this extraction and retain all new evidence.
set -euo pipefail

unset PYTHONOPTIMIZE PYTHONPATH LEAN_PATH LEAN_SYSROOT LEAN_SRC_PATH
here=$(cd "$(dirname "$0")" && pwd)
exec python3 -I -B "$here/kernel.py" "$@"
