#!/usr/bin/env bash
# Build fixed public tool revisions for Lean 4.19.0. No proof objects are reused.
set -euo pipefail
unset LEAN_PATH LEAN_SRC_PATH LEAN_SYSROOT PYTHONOPTIMIZE PYTHONPATH

root=$(cd "$(dirname "$0")/.." && pwd)
tools=${F34_TOOLS:-"$root/.tools"}
mkdir -p "$tools"
tools=$(cd "$tools" && pwd)
cd "$root/lean"
[[ $(cat lean-toolchain) = leanprover/lean4:v4.19.0 ]]
prefix=$(lean --print-prefix)
export PATH="$prefix/bin:$PATH" LEAN_SYSROOT="$prefix" LEAN_NUM_THREADS=1
version=$(lean --version)
[[ $version = 'Lean (version 4.19.0,'* && $version = *'6caaee842e94'* ]]
[[ $(lean --githash) = 6caaee842e9495688c1567e78c0e68dbb96942aa ]]
printf '%s\n' "$version"
lake --version

checkout() {
    local name=$1 url=$2 revision=$3 dir="$tools/$1"
    if [[ ! -d "$dir/.git" ]]; then
        if [[ -d "$dir" && -n $(ls -A "$dir") ]]; then
            echo "Refusing to overwrite an existing non-Git tool directory: $dir" >&2
            exit 1
        fi
        git init -q "$dir"
        git -C "$dir" remote add origin "$url"
    fi
    if ! git -C "$dir" rev-parse --verify --quiet HEAD >/dev/null; then
        git -C "$dir" fetch --no-tags --depth=1 origin "$revision"
        git -C "$dir" checkout --detach FETCH_HEAD
    fi
    [[ $(git -C "$dir" rev-parse HEAD) = "$revision" ]]
    [[ -z $(git -C "$dir" status --porcelain) ]]
    printf '%s %s\n' "$name" "$revision"
}

checkout lean4checker https://github.com/leanprover/lean4checker e11f65c651edd58d68ba260015d2bfde5102cd7f
checkout lean4export https://github.com/leanprover/lean4export bae5a4a9c1cddec1fd97a82907cb5be9da884b2d
checkout nanoda_lib https://github.com/ammkrn/nanoda_lib 0da9f98feadd3a0a2ef4b3dbcf52a298a6fef929
(cd "$tools/lean4checker" && lake build lean4checker)
(cd "$tools/lean4export" && lake build lean4export)

if [[ $(rustc --version 2>/dev/null) = 'rustc 1.94.0 '* &&
      $(cargo --version 2>/dev/null) = 'cargo 1.94.0 '* ]]; then
    run_rust_tool() { "$@"; }
else
    rustup toolchain install 1.94.0 --profile minimal --no-self-update
    run_rust_tool() { rustup run 1.94.0 "$@"; }
fi
run_rust_tool rustc -Vv
run_rust_tool cargo -V
(
    cd "$tools/nanoda_lib"
    CARGO_TARGET_DIR="$tools/target" run_rust_tool cargo build --locked --release --jobs 1 --bin nanoda_bin
)
for name in lean4checker lean4export nanoda_lib; do
    [[ -z $(git -C "$tools/$name" status --porcelain) ]]
done
run_rust_tool rustc -Vv > "$tools/rust-version.txt"
run_rust_tool cargo -V > "$tools/cargo-version.txt"
F34_TOOLS="$tools" python3 -I -B "$root/verification/audit/kernel.py" record-tools
