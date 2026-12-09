#!/usr/bin/env bash
# Recheck freshly built project objects. Each 'all' run needs a fresh output directory.
set -euo pipefail

here=$(cd "$(dirname "$0")" && pwd)
project=$(cd "$here/../lean" && pwd)
tools=${F33_TOOLS:-"$here/../.kernel-tools"}
out=${F33_OUT:-"$here/../.kernel-output"}
if [[ $tools != /* ]]; then tools="$PWD/$tools"; fi
mkdir -p "$out"
out=$(cd "$out" && pwd)
cd "$project"
export LEAN_SYSROOT
LEAN_SYSROOT=$(lean --print-prefix)
export PATH="$LEAN_SYSROOT/bin:$PATH" LEAN_NUM_THREADS=1
export LEAN4CHECKER=${LEAN4CHECKER:-"$tools/lean4checker/.lake/build/bin/lean4checker"}
export LEAN4EXPORT=${LEAN4EXPORT:-"$tools/lean4export/.lake/build/bin/lean4export"}
export NANODA=${NANODA:-"$tools/target/release/nanoda_bin"}

# Build the search paths explicitly. The statement specimen and bare Init each
# have an import environment separate from the proof objects.
packages=()
for dir in "$project"/.lake/packages/*/.lake/build/lib/lean; do
    if [[ -d "$dir" ]]; then packages+=("$dir"); fi
done
join_paths() { local IFS=:; echo "$*"; }
pkg_path=$(join_paths "${packages[@]}")
: "${pkg_path:?Build the pinned dependencies and project first}"
proof_path="$project/.lake/build/lib/lean:$pkg_path"

fresh() {
    LEAN_PATH="$proof_path" "$LEAN4CHECKER" --fresh ZiminF33.Exact
}

controls() {
    python3 -I -B "$here/controls.py" "$out/controls"
}

make_exports() {
    local ref="$out/reference" primitive_names
    local -a roots primitives
    mkdir "$ref"
    cp "$here/M6_REFERENCE.lean" "$ref/"
    mapfile -t roots < <(sed -n 's/^axiom \([a-zA-Z_0-9]*\).*/ZiminF33.\1/p' "$ref/M6_REFERENCE.lean")
    [[ ${#roots[@]} = 11 ]]
    printf 'root %s\n' "${roots[@]}"
    (
        cd "$ref"
        export LEAN_PATH="$pkg_path:$ref"
        lean -j1 -R . -o M6_REFERENCE.olean M6_REFERENCE.lean
        "$LEAN4EXPORT" M6_REFERENCE -- "${roots[@]}" > "$out/reference.ndjson"
    )
    LEAN_PATH="$proof_path" "$LEAN4EXPORT" ZiminF33.Exact -- "${roots[@]}" > "$out/full.ndjson"
    (
        cd "$out"
        export LEAN_PATH="$LEAN_SYSROOT/lib/lean"
        "$LEAN4EXPORT" Init -- propext Classical.choice Quot.sound > axioms.ndjson
        python3 -I -B "$here/statements.py" primitives full.ndjson > primitive-names.json
        primitive_names=$(python3 -Ic 'import json; print(*json.load(open("primitive-names.json"))["live"])')
        read -r -a primitives <<< "$primitive_names"
        "$LEAN4EXPORT" Init -- "${primitives[@]}" > primitives.ndjson
        sha256sum -c "$here/EXPORTS.sha256"
    )
}

nanoda() {
    (
        cd "$out"
        cat > nanoda.json <<'JSON'
{
  "export_file_path": "full.ndjson",
  "num_threads": 1,
  "permitted_axioms": ["propext", "Classical.choice", "Quot.sound"],
  "unpermitted_axiom_hard_error": true,
  "unsafe_permit_all_axioms": false,
  "nat_extension": true,
  "string_extension": true,
  "print_success_message": true
}
JSON
        cat nanoda.json
        "$NANODA" nanoda.json
    )
}

compare() {
    (
        cd "$out"
        python3 -I -B "$here/statements.py" compare reference.ndjson axioms.ndjson primitives.ndjson full.ndjson meaning.json
        python3 -I -B "$here/declaration_order.py" full.ndjson
    )
}

case "${1:-all}" in
    fresh) fresh ;;
    controls) controls ;;
    export) make_exports ;;
    nanoda) nanoda ;;
    compare) compare ;;
    all) fresh; controls; make_exports; nanoda; compare ;;
    *) echo "Usage: $0 {all|fresh|controls|export|nanoda|compare}" >&2; exit 2 ;;
esac
