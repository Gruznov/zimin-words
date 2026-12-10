#!/usr/bin/env bash
# Check the proof objects built in this extraction and retain all new evidence.
set -euo pipefail

here=$(cd "$(dirname "$0")" && pwd)
exec python3 -I -B "$here/audit/kernel.py" "$@"
