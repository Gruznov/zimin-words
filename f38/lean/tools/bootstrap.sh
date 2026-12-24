#!/usr/bin/env bash
# Install the public external dependencies into a dedicated Linux x86_64 directory.
set -euo pipefail
unset LEAN_PATH LEAN_SRC_PATH LEAN_SYSROOT PYTHONOPTIMIZE
export LEAN_NUM_THREADS=1 GIT_CONFIG_COUNT=1 GIT_CONFIG_KEY_0=gc.auto GIT_CONFIG_VALUE_0=0
if [[ $# != 1 || $(uname -sm) != "Linux x86_64" ]]; then
    echo 'Usage on Linux x86_64: bash tools/bootstrap.sh <external-dependency-directory>' >&2
    exit 2
fi
project=$(cd "$(dirname "$0")/.." && pwd)
mkdir -p "$1"
dest=$(cd "$1" && pwd)
if [[ "$dest" == "$project" || "$dest" == "$project/"* ]]; then
    echo 'Choose a dependency directory outside the Lean project.' >&2
    exit 2
fi
mkdir -p "$dest/packages" "$dest/tools"
cd "$dest"

download() {
    local url=$1 file=$2 digest=$3
    if [[ ! -f $file ]]; then
        curl -sS --fail --location --retry 3 "$url" -o "$file.part"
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
(cd packages/mathlib && lake exe cache get Mathlib/Algebra/BigOperators/Fin.lean Mathlib/Algebra/Order/BigOperators/Group/Finset.lean Mathlib/Algebra/Order/Ring/Int.lean Mathlib/Data/Fin/Basic.lean Mathlib/Data/Fin/Tuple/Basic.lean Mathlib/Data/Fintype/CardEmbedding.lean Mathlib/Data/List/FinRange.lean Mathlib/Data/List/OfFn.lean Mathlib/Tactic/Ring.lean)

checkout tools/lean4checker https://github.com/leanprover/lean4checker e11f65c651edd58d68ba260015d2bfde5102cd7f
checkout tools/lean4export https://github.com/leanprover/lean4export bae5a4a9c1cddec1fd97a82907cb5be9da884b2d
checkout tools/nanoda_lib https://github.com/ammkrn/nanoda_lib 0da9f98feadd3a0a2ef4b3dbcf52a298a6fef929
(cd tools/lean4checker && lake build lean4checker)
(cd tools/lean4export && lake build lean4export)
download https://static.rust-lang.org/rustup/archive/1.29.3/x86_64-unknown-linux-gnu/rustup-init \
    rustup-init b1c8cb14e30889e7e2999e6b69e62d9e9b9ffc0f4df8180564d306d9680e6c55
chmod +x rustup-init
export RUSTUP_HOME="$dest/rustup" CARGO_HOME="$dest/cargo"
./rustup-init -y --no-modify-path --profile minimal --default-toolchain 1.94.0
(cd tools/nanoda_lib && CARGO_TARGET_DIR="$dest/tools/target" "$CARGO_HOME/bin/cargo" +1.94.0 build --locked --release --jobs 1 --bin nanoda_bin)

python3 - "$dest" <<'PY'
import hashlib, json, pathlib, shlex, subprocess, sys
base = pathlib.Path(sys.argv[1])
tools = base/'tools'
def sha(path):
    with path.open('rb') as f:
        h = hashlib.sha256()
        for block in iter(lambda: f.read(1024 * 1024), b''):
            h.update(block)
    return h.hexdigest()
paths = {'checker':'lean4checker/.lake/build/bin/lean4checker',
         'exporter':'lean4export/.lake/build/bin/lean4export',
         'nanoda':'target/release/nanoda_bin'}
revisions = {name:subprocess.check_output(['git', '-C', tools/name, 'rev-parse', 'HEAD'], text=True).strip()
             for name in ('lean4checker', 'lean4export', 'nanoda_lib')}
lean = base/'lean-4.19.0-linux/bin/lean'
record = {'revisions': revisions,
          'lean': {'version': subprocess.check_output([lean, '--version'], text=True).strip(), 'sha256': sha(lean)},
          'binaries': {k: {'path': p, 'sha256': sha(tools/p)} for k,p in paths.items()}}
(tools/'tools.json').write_text(json.dumps(record, sort_keys=True, indent=2)+'\n')
exports = {'F38_INFRA':base, 'F38_PACKAGES':base/'packages', 'ZIMIN_KERNEL_TOOLS':tools,
           'LEAN4CHECKER':tools/paths['checker'],
           'LEAN4EXPORT':tools/paths['exporter'], 'NANODA':tools/paths['nanoda']}
(base/'env.sh').write_text('\n'.join(f'export {k}={shlex.quote(str(p))}' for k,p in exports.items())
                           + f'\nexport PATH={shlex.quote(str(lean.parent))}:"$PATH"\n')
PY
printf 'Run: source %q\n' "$dest/env.sh"
