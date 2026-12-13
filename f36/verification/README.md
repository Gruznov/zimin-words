# Reproduce the checks

Use a fresh extraction on Linux x86-64 with Bash, Python 3.11 or later with psutil, Git, curl, CA certificates, GNU coreutils and tar, zstd, unzip, a C compiler and linker. Allow outbound HTTPS for public dependencies and a stack limit of at least 256 MiB. Use a directory without colons in its path. Keep Python assertions enabled. Use a shell with enough thread capacity for Lean's asynchronous elaborator even with one worker.

From the directory containing the two downloaded assets, run

```bash
set -euo pipefail
sha256sum -c f36-lean-v1.0.tar.sha256
tar -xf f36-lean-v1.0.tar
cd f36
sha256sum -c provenance/PROOF_FILES.sha256
sha256sum -c provenance/EXECUTION_INPUTS.sha256
bash verification/build.sh
bash verification/setup-kernels.sh
bash verification/kernel.sh
```

All three scripts run from the extracted sources without a repository checkout or project objects. Start again in a fresh directory after an interruption. Only a successful exit from all steps and both final result files with `completed` and `ok` true count as completion.

## Build and tests

The default build downloads and verifies Lean 4.19.0, checks out all nine [locked dependencies](../lean/lake-manifest.json), and fetches the Mathlib cache for the imported modules. It checks the generated literal, spelling, anchor table and interval proofs. The [runner](run.py) builds the project in import order with `lean -j1 -s 262144`. It compiles the final module and the public alias. Lake's package version is the original project metadata. Version 1.0 identifies this distribution.

The tests check the import closure, the separate upper branch, all 245 interval types, a Lean dump of the word and the [twelve theorem types](../lean/tests/l8/Roots.lean). They inspect axioms and proof dependencies, exercise the empty and boundary lengths, and demand specific failures for false claims. Compiler-generated helper definitions are counted separately. Every project theorem must use only a subset of `propext`, `Classical.choice` and `Quot.sound`.

## Kernel and statement checks

Setup builds lean4checker, lean4export and nanoda at the revisions in [setup-kernels.sh](setup-kernels.sh), using Rust 1.94.0 and the locked Cargo graph. The script keeps its Rust and Cargo directories local. Before replay, the runner rechecks object digests and tool identities.

1. Run `lean4checker --verbose --fresh ZiminF36.Exact`.
2. Compile the [statement reference](../lean/spec/L1Reference.lean) and its companion files in isolation. Their axioms describe target types for comparison. No proof module imports them.
3. Export the transitive closure of 45 theorem roots including the twelve public ones, together with the audited definitions. Stream A uses literal strings. Stream B spells those strings using Lean constructors. [Two comparisons](STRING_ENCODING.md) check the transformation.
4. Run strict, single-threaded nanoda separately on each complete stream, allowing only the three axioms above. Compare each stream with the isolated reference and check declaration order, completeness, proof paths and witness bytes. The upper proof must be independent of the lower certificate.
5. Require rejection of proof corruption, a foreign axiom, changed definitions and thresholds, a missing root, a dangling reference, a wrong letter and swapped chunks.

Inspect `.verification/build/result.json` and `.verification/kernel/result.json`. Their sibling `commands/` directories contain timings and logs. Further receipts are in `.verification/kernel/kernel/`. The summary in [RESULTS.md](RESULTS.md) distinguishes fresh runs from checks of earlier exports.

## Optional dependency reuse

With a trusted prebuilt dependency cache, put the pinned Lean and Lake on PATH and export `F36_PACKAGES` as the directory containing the nine Git checkouts with their compiled dependencies. Set it before the build and keep it throughout. With a matching checker installation from setup, set `ZIMIN_KERNEL_TOOLS` to its absolute `tools/` directory containing `tools.json` and skip the setup command. These options trust cached artifacts. Neither permits reuse of project objects. For the default workflow leave both variables unset.

## Recreate the archive

Before building, from an untouched `f36/` directory, run `mkdir ../repacked` and `python3 provenance/pack.py ../repacked`. Compare the result with the original using `cmp ../f36-lean-v1.0.tar ../repacked/f36-lean-v1.0.tar`. The [inventory](../provenance/RELEASE.json) covers all files except itself. The external checksum covers the entire sorted, uncompressed USTAR archive including the inventory.
