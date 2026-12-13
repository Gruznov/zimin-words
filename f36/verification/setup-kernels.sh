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
test -s .verification/build/result.json
mkdir -p "$dest/tools"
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
lean = pathlib.Path(subprocess.check_output(["lean", "--print-prefix"], text=True).strip()).resolve()/"bin/lean"
record = {'revisions': revisions,
          'lean': {'version': subprocess.check_output([lean, '--version'], text=True).strip(), 'sha256': sha(lean)},
          'binaries': {k: {'path': p, 'sha256': sha(tools/p)} for k,p in paths.items()}}
(tools/'tools.json').write_text(json.dumps(record, sort_keys=True, indent=2)+'\n')
PY
