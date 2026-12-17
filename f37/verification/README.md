# Reproduce the seven-letter proof

Use a fresh extraction on Linux x86-64. The verified environment used Python 3.12 with psutil 7.0.0, Bash, GNU coreutils, Git, curl, CA certificates, tar, zstd, unzip, a C compiler and a linker. Allow outbound HTTPS during setup. Choose an absolute path without colons. The stack hard limit must allow 256 MiB. Plan for at least 8 GiB of available memory and 20 GiB of free disk space, with more room for dependency downloads and caches. Keep Python assertions enabled.

## Prepare a clean directory

From the directory containing the two release assets, run

```bash
set -euo pipefail
sha256sum -c f37-lean-v1.0.tar.sha256
tar -xf f37-lean-v1.0.tar
cd f37
sha256sum -c provenance/PROOF_FILES.sha256
sha256sum -c provenance/EXECUTION_INPUTS.sha256
python3 -m venv .venv
source .venv/bin/activate
python3 -m pip install psutil==7.0.0
unset F37_INFRA
bash lean/tools/bootstrap.sh "$PWD/.deps"
```

[Bootstrap](../lean/tools/bootstrap.sh) downloads Lean 4.19.0, checks out nine locked dependencies, requests the Mathlib cache for the imported modules, and builds lean4checker, lean4export and nanoda. It uses a local Rust installation and the locked Cargo graph. This step may take time. If you already have the exact installation produced by this script, you can instead source its `env.sh` in an active Python environment. The runner checks versions, dependency and tool hashes, and the absence of the project's compiled modules from dependency directories. Cached dependencies remain a trust assumption.

## Short test

```bash
bash verification/run.sh smoke
```

The optional test runs the first 31 steps. It regenerates and checks the packed data, validates the coverage sources, compiles the first 20 modules, compares two Lean dumps with the literal, and checks all 1032687 anchor keys. Look for `SMOKE PASS 31`. This test stops before the remaining interval proofs, upper bound and independent kernels. It uses its own directory, so a subsequent full run starts from source.

## Full verification

```bash
bash verification/run.sh full
```

The [runner](run.py) creates a separate snapshot in `.verification/full`. It restores the relative input paths used in the original build. `lean/` becomes `snapshot/lean-f37/`, `witness.txt` becomes `snapshot/phase-01-last/candidate/witness.txt`, and the preflight and independent reader directories become `snapshot/lean-l0/` and `snapshot/review-lean-l1/`. The project is compiled directly with the pinned Lean executable and a single worker. This includes generation of Data, Spelling and Anchors before compiling their consumers. The Lake project version is separate from the distribution version.

The full cycle checks the interval assembly and upper proof, the dependency closure, the exact theorem types, the permitted axioms, positive examples and specific failures of false claims. It then invokes `lean4checker --verbose --fresh ZiminF37.Exact`. Finally it checks both complete exports using nanoda, compares statements against an isolated specification, and reads back the witness and certificate structure. The specification declarations in [spec](../lean/spec) serve as comparisons only. No proof module imports them.

Require exit status zero and `F37 FULL PASS`. The final check compares the module count, object digest, public names, stream hashes and nanoda reports with [RUN.json](RUN.json). Inspect `.verification/full/result.json`, `audit.json`, `done/` and `attempts/` for the local record. Elapsed time, commands and paths may vary. Every saved step is bound to the preceding checkpoint and the contents of its output files.

A single invocation has a time budget of about 35 hours. Individual checks have their own time limits. On a clean interruption, wait for the worker and any children to exit, then run `bash verification/run.sh resume` in the same environment and directory. Completed steps are checked before reuse. If a final result exists, run `bash verification/run.sh verify` to recheck the saved files and reports. This does not execute the kernels again. Start from a fresh extraction if an incomplete setup, changed inputs or damaged files prevent resumption.

## Recreate the source archive

From an untouched `f37/` directory before installing dependencies or running tests, use

```bash
mkdir ../repacked
python3 -I -B provenance/pack.py ../repacked
cmp ../f37-lean-v1.0.tar ../repacked/f37-lean-v1.0.tar
```

The packer checks all file names and bytes against the inventory and writes a sorted USTAR archive with fixed metadata. The external SHA-256 covers the inventory itself.
