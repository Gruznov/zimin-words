#!/usr/bin/env bash
# Build a fresh extraction using the locked dependencies and one Lean process at a time.
set -euo pipefail
root=$(cd "$(dirname "$0")/.." && pwd)
cd "$root/lean"
export LEAN_NUM_THREADS=1 PYTHONDONTWRITEBYTECODE=1 GIT_OPTIONAL_LOCKS=0
unset LEAN_PATH LEAN_SRC_PATH LEAN_SYSROOT PYTHONOPTIMIZE PYTHONPATH
out=${F35_BUILD_OUT:-"$root/.verification/build"}
if [[ $out != /* ]]; then out="$PWD/$out"; fi
[[ ! -e "$out" ]] || { echo "Use a fresh build output directory: $out" >&2; exit 1; }
[[ ! -e .lake/build ]] || { echo 'Use a fresh extraction: lean/.lake/build already exists.' >&2; exit 1; }
mkdir -p "$out"
out=$(cd "$out" && pwd)
export F35_BUILD_OUTPUT="$out"

run() {
  local start=$SECONDS rc=0
  printf '+'; printf ' %q' "$@"; printf '\n'
  "$@" || rc=$?
  printf '[exit %d, wall %ds]\n' "$rc" "$((SECONDS - start))"
  return "$rc"
}

commit=6caaee842e9495688c1567e78c0e68dbb96942aa
run lean --version
run lake --version
run python3 --version
run python3 -c 'import sys; sys.exit(0 if sys.version_info >= (3, 12) else "Python 3.12 or later is required")'
run git --version
[[ $(lean --githash) == "$commit" ]] || { echo "Expected Lean 4.19.0 at $commit" >&2; exit 1; }
export LEAN_SYSROOT
LEAN_SYSROOT=$(lean --print-prefix)
export PATH="$LEAN_SYSROOT/bin:$PATH"
(cd "$root" && run sha256sum -c provenance/PROOF_FILES.sha256)
(cd "$root" && run sha256sum -c provenance/EXECUTION_INPUTS.sha256)
run python3 -B tools/anchors.py --check
run python3 -B tools/ranges.py --check
cp lake-manifest.json "$out/lake-manifest.json"

python3 - <<'PY' > "$out/packages.tsv"
import json
for p in json.load(open('lake-manifest.json'))['packages']:
    print(p['url'], p['rev'], p['name'], sep='\t')
PY
mkdir -p .lake/packages
while IFS=$'\t' read -r url rev name; do
  dest=".lake/packages/$name"
  if [[ ! -d "$dest/.git" ]]; then
    [[ ! -e "$dest" ]] || { echo "Unexpected dependency directory: $dest" >&2; exit 1; }
    if [[ -n ${F35_PACKAGES:-} ]]; then
      run cp -a "$(cd "$F35_PACKAGES/$name" && pwd -P)" "$dest"
    else
      run git init -q "$dest"
      run git -C "$dest" remote add origin "$url"
      run git -C "$dest" fetch -q --depth=1 origin "$rev"
      run git -C "$dest" checkout -q --detach FETCH_HEAD
      if [[ $name == proofwidgets ]]; then
        run git -C "$dest" fetch -q --depth=1 --no-tags origin tag v0.0.57
      fi
    fi
  fi
  [[ $(git -C "$dest" rev-parse HEAD) == "$rev" ]] || { echo "Wrong dependency revision: $name" >&2; exit 1; }
  [[ -z $(git -C "$dest" status --porcelain --untracked-files=normal) ]] || { echo "Modified dependency: $name" >&2; exit 1; }
  printf '%s %s\n' "$name" "$rev"
done < "$out/packages.tsv"
[[ $(lake env lean --githash) == "$commit" ]] || { echo 'Unexpected Lake toolchain' >&2; exit 1; }

python3 "$root/verification/source_order.py" --mathlib > "$out/mathlib-imports.txt"
mapfile -t imports < "$out/mathlib-imports.txt"
[[ ${#imports[@]} -gt 0 ]]
need_cache=0
for mod in "${imports[@]}"; do
  [[ -f ".lake/packages/mathlib/.lake/build/lib/lean/${mod//./\/}.olean" ]] || need_cache=1
done
if [[ $need_cache == 1 ]]; then
  run lake exe cache get "${imports[@]}"
fi
run cmp lake-manifest.json "$out/lake-manifest.json"

paths=("$root/lean/.lake/build/lib/lean")
while IFS=$'\t' read -r url rev name; do
  p="$root/lean/.lake/packages/$name/.lake/build/lib/lean"
  [[ ! -d "$p" ]] || paths+=("$p")
done < "$out/packages.tsv"
LEAN_PATH=$(IFS=:; echo "${paths[*]}")
export LEAN_PATH
run python3 -B "$root/verification/build.py"
run cmp lake-manifest.json "$out/lake-manifest.json"
