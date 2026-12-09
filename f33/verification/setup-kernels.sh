#!/usr/bin/env bash
# Build the two Lean executables and the independent Rust kernel at fixed commits.
set -euo pipefail

root=$(cd "$(dirname "$0")/.." && pwd)
tools=${F33_TOOLS:-"$root/.kernel-tools"}
mkdir -p "$tools"
tools=$(cd "$tools" && pwd)
cd "$root/lean"
prefix=$(lean --print-prefix)
export PATH="$prefix/bin:$PATH" LEAN_NUM_THREADS=1
lean --version
lake --version

checkout() {
    local name=$1 url=$2 revision=$3 dir="$tools/$1"
    if [[ ! -d "$dir/.git" ]]; then
        git init -q "$dir"
        git -C "$dir" remote add origin "$url"
    fi
    if ! git -C "$dir" rev-parse --verify --quiet HEAD >/dev/null; then
        git -C "$dir" fetch --no-tags --depth=1 origin "$revision"
        git -C "$dir" checkout --detach FETCH_HEAD
    fi
    [[ $(git -C "$dir" rev-parse HEAD) = "$revision" ]]
    [[ -z $(git -C "$dir" status --porcelain) ]]
    echo "$name $revision"
}

checkout lean4checker https://github.com/leanprover/lean4checker e11f65c651edd58d68ba260015d2bfde5102cd7f
checkout lean4export https://github.com/leanprover/lean4export bae5a4a9c1cddec1fd97a82907cb5be9da884b2d
checkout nanoda_lib https://github.com/ammkrn/nanoda_lib 0da9f98feadd3a0a2ef4b3dbcf52a298a6fef929
(cd "$tools/lean4checker" && lake build lean4checker)
(cd "$tools/lean4export" && lake build lean4export)

# A standalone distribution and a rustup-managed distribution can both
# supply the pinned compiler and Cargo. Select the same pair for the build.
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
for dir in lean4checker lean4export nanoda_lib; do
    [[ -z $(git -C "$tools/$dir" status --porcelain) ]]
done
(cd "$tools" && sha256sum lean4checker/.lake/build/bin/lean4checker lean4export/.lake/build/bin/lean4export target/release/nanoda_bin)
