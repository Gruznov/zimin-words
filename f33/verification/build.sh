#!/usr/bin/env bash
# Run in a freshly unpacked package. Writes only the package's lean/.lake/ and tool caches.
set -euo pipefail
root=$(cd "$(dirname "$0")/.." && pwd)
cd "$root/lean"
export LEAN_NUM_THREADS=1 PYTHONDONTWRITEBYTECODE=1 GIT_OPTIONAL_LOCKS=0
unset LEAN_PATH LEAN_SRC_PATH PYTHONOPTIMIZE PYTHONPATH

run() {
  local start=$SECONDS rc=0
  printf '+'
  printf ' %q' "$@"
  printf '\n'
  "$@" || rc=$?
  printf '[exit %d, wall %ds]\n' "$rc" "$((SECONDS - start))"
  return "$rc"
}

[[ ! -e .lake && ! -L .lake ]] || { echo "Use a fresh extraction (lean/.lake already exists)." >&2; exit 1; }
scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT
run lean --version
run lake --version
run python3 --version
run python3 -c 'import sys; sys.exit(0 if sys.version_info >= (3, 12) else "Python 3.12 or later is required")'
run git --version
commit=6caaee842e9495688c1567e78c0e68dbb96942aa
[[ "$(lean --githash)" == "$commit" ]] || { echo "Expected Lean 4.19.0 at $commit" >&2; exit 1; }
run python3 ../verification/check_data.py ../data --self-test
run python3 ../tools/gen_table.py --check
run python3 ../tools/gen_witness.py --check
run python3 ../verification/check_generated.py

cp lake-manifest.json "$scratch/manifest.json"
python3 - <<'PY' > "$scratch/packages.tsv"
import json
for pkg in json.load(open("lake-manifest.json"))["packages"]:
    print(pkg["url"], pkg["rev"], pkg["name"], sep="\t")
PY
mkdir -p .lake/packages
while IFS=$'\t' read -r url rev name; do
  dest=".lake/packages/$name"
  if [[ -n ${F33_PACKAGES:-} ]]; then
    # Copy just this locked dependency into the new project; never borrow project oleans.
    run cp -a "$(cd "$F33_PACKAGES/$name" && pwd -P)" "$dest"
  else
    run git init -q "$dest"
    run git -C "$dest" remote add origin "$url"
    run git -C "$dest" fetch -q --depth=1 origin "$rev"
    run git -C "$dest" checkout -q --detach FETCH_HEAD
    if [[ $name == proofwidgets ]]; then
      run git -C "$dest" fetch -q --depth=1 --no-tags origin tag v0.0.57
    fi
  fi
  actual=$(git -C "$dest" rev-parse HEAD)
  printf '%s %s\n' "$name" "$actual"
  [[ $actual == "$rev" ]] || { echo "$name: expected $rev" >&2; exit 1; }
  [[ -z "$(git -C "$dest" status --porcelain --untracked-files=normal)" ]] ||
    { echo "$name: modified dependency checkout" >&2; exit 1; }
done < "$scratch/packages.tsv"
# Lake and its Lean subprocess must use the same release.
[[ "$(lake env lean --githash)" == "$commit" ]] || { echo "Unexpected Lake toolchain" >&2; exit 1; }
imports=()
while IFS= read -r mod; do imports+=("$mod"); done < <(
  find ZiminF33 -name '*.lean' -exec sed -n 's/^import \(Mathlib[.A-Za-z0-9_]*\)$/\1/p' {} + | LC_ALL=C sort -u
)
[[ ${#imports[@]} -gt 0 ]]
need_cache=0
for mod in "${imports[@]}"; do
  [[ -f ".lake/packages/mathlib/.lake/build/lib/lean/${mod//./\/}.olean" ]] || need_cache=1
done
if [[ $need_cache == 1 ]]; then
  run lake exe cache get "${imports[@]}"
fi

run lake build ZiminF33.Certificate.Check
# Run one target at a time so Lake cannot launch several heavy page reductions together.
for page in ZiminF33/Certificate/Pages/P??.lean; do
  module=${page%.lean}
  run lake build "${module//\//.}"
done
run lake build
run lake env lean -j 1 ZiminF33/Audit.lean
run cmp lake-manifest.json "$scratch/manifest.json"
printf 'PASS: clean project build, finite data, generated sources and axiom audit.\n'
