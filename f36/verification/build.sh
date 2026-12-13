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
[[ ! -e lean/.lake && ! -e .verification/build ]]
if [[ -z ${F36_PACKAGES:-} ]]; then
mkdir -p "$dest/packages"
cd "$dest"
download() {
    local url=$1 file=$2 digest=$3
    if [[ ! -f $file ]]; then
        curl --fail --location --retry 3 "$url" -o "$file.part"
        printf '%s  %s\n' "$digest" "$file.part" | sha256sum --check
        mv "$file.part" "$file"
    else
        printf '%s  %s\n' "$digest" "$file" | sha256sum --check
    fi
}

checkout() {
    local dir=$1 url=$2 revision=$3
    if [[ ! -d $dir/.git ]]; then
        git init -q "$dir"
        git -C "$dir" remote add origin "$url"
    fi
    if ! git -C "$dir" cat-file -e "$revision^{commit}" 2>/dev/null; then
        git -C "$dir" fetch --depth=1 origin "$revision"
    fi
    if [[ -n $(git -C "$dir" status --porcelain) ]]; then
        echo "Modified public checkout: $dir" >&2
        exit 1
    fi
    git -C "$dir" checkout -q --detach "$revision"
    test "$(git -C "$dir" rev-parse HEAD)" = "$revision"
}

download https://github.com/leanprover/lean4/releases/download/v4.19.0/lean-4.19.0-linux.tar.zst \
    lean.tar.zst 6fe3ce97a58f44e2b3567d455b994eacec5bfe9ae7774f2a573444480ba813fe
tar -I zstd -xf lean.tar.zst
export PATH="$dest/lean-4.19.0-linux/bin:$PATH"
test "$(lean --githash)" = 6caaee842e9495688c1567e78c0e68dbb96942aa

python3 - "$project/lake-manifest.json" > "$dest/packages.tsv" <<'PY'
import json, sys
for p in json.load(open(sys.argv[1]))['packages']:
    print(p['name'], p['url'], p['rev'], sep='\t')
PY
while IFS=$'\t' read -r name url rev; do
    checkout "packages/$name" "$url" "$rev"
done < packages.tsv
# Lake resolves ProofWidgets cloud releases by tag. A shallow fetch by SHA
# alone does not provide the tag reference on first install.
git -C packages/proofwidgets fetch --depth=1 origin refs/tags/v0.0.57:refs/tags/v0.0.57
test "$(git -C packages/proofwidgets rev-parse 'v0.0.57^{commit}')" = c4919189477c3221e6a204008998b0d724f49904
mkdir -p packages/mathlib/.lake/packages
while IFS=$'\t' read -r name url rev; do
    if [[ $name != mathlib ]]; then
        ln -sfn "$dest/packages/$name" "packages/mathlib/.lake/packages/$name"
    fi
done < packages.tsv
(cd packages/mathlib && lake exe cache get Mathlib/Algebra/BigOperators/Fin.lean Mathlib/Algebra/Order/BigOperators/Group/Finset.lean Mathlib/Algebra/Order/Ring/Int.lean Mathlib/Data/Fin/Tuple/Basic.lean Mathlib/Data/Fintype/CardEmbedding.lean Mathlib/Data/List/Chain.lean Mathlib/Data/List/FinRange.lean Mathlib/Data/List/OfFn.lean Mathlib/Tactic/Linarith.lean Mathlib/Tactic/Ring.lean)

export F36_PACKAGES="$dest/packages"
fi
F36_PACKAGES=$(cd "$F36_PACKAGES" && pwd -P)
export F36_PACKAGES
cd "$root"
if [[ -x "$dest/lean-4.19.0-linux/bin/lean" ]]; then
    export PATH="$dest/lean-4.19.0-linux/bin:$PATH"
fi
test "$(lean --githash)" = 6caaee842e9495688c1567e78c0e68dbb96942aa
python3 -B verification/run.py build
sha256sum --check --quiet provenance/EXECUTION_INPUTS.sha256
