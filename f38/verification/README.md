# Reproduce the eight-letter proof

The example can be checked with Python alone. The Lean proof and both kernel checks require a Linux x86-64 environment. [Verification report](RESULTS.md) · [Proof guide](../PROOF.md)

## Extract and check the files

Download the two named release assets. In Bash, with GNU coreutils and tar, run

```bash
set -euo pipefail
sha256sum -c f38-lean-v1.0.tar.sha256
tar -xf f38-lean-v1.0.tar
cd f38
sha256sum --quiet -c provenance/PROOF_FILES.sha256
sha256sum --quiet -c provenance/EXECUTION_INPUTS.sha256
```

Use Python 3.11 or later with assertions enabled. To check the example directly, run

```bash
python3 -IB verification/witness.py witness.txt
```

The checker compares exact byte strings for inclusion-minimal returns, checks the length and digest and exhibits an occurrence for each of the 16 one-letter extensions. The final line ends in `PASS`.

## Prepare the dependencies

Use a fresh extraction in an absolute path without colons. Install Bash, Git, curl, CA certificates, tar, zstd, unzip, a C compiler and a linker. Allow outbound HTTPS during setup. Plan for 10 GiB of available memory and at least 20 GiB of free disk space, with additional space for downloads and caches. The hard stack limit must allow 256 MiB.

```bash
bash lean/tools/bootstrap.sh "$PWD/.deps"
source "$PWD/.deps/env.sh"
```

[Bootstrap](../lean/tools/bootstrap.sh) downloads Lean 4.19.0, checks out the nine dependencies pinned by [the Lake manifest](../lean/lake-manifest.json), fetches the Mathlib cache and builds lean4checker, lean4export and nanoda. Rust is installed under the dependency directory. If this installation already exists, source its `env.sh` instead of repeating setup. Reuse of compiled dependency caches is a trust assumption.

## Short test

```bash
bash verification/run.sh smoke
```

Look for `F38 SMOKE PASS`. This regenerates and checks 338 Lean sources and two JSON files, checks the ASCII example, and builds the first 27 modules and the final data block. The test stops before the remaining blocks, the proof of the threshold and the independent kernel checks. Its working copy is in `.verification/smoke`.

## Full verification

```bash
bash verification/run.sh full
```

[The driver](run.py) builds a fresh copy under `.verification/full/lean`. It compiles the modules with Lean directly. The generators run before compilation. A plain Lake build in the source directory lacks the generated modules. Set `F38_JOBS` to an integer from 1 through 5 to choose the number of concurrent data blocks. The default is 2. Each Lean process uses one worker. The two nanoda checks use four threads each and run in sequence.

The driver compares all 420 object hashes, checks the public types and axiom dependencies, tests the alphabet transport and runs the regression comparisons. The [kernel driver](kernel.py) builds an isolated reference, replays the public import from an empty environment and exports the dependencies of 14 theorem roots. The replay target [l8.Replay](../lean/l8/Replay.lean) contains just `import ZiminF38`. This single target avoids matching every module under the `ZiminF38` prefix.

Both exported streams are checked with nanoda. The driver also compares their structure and reads back the statement types, dependencies, pages and route. The checked streams remain in the working copy. No compiled proof objects or export streams are needed as inputs.

Require exit status zero, `F38 FULL PASS` and `.verification/full/result.json`. Inspect the `logs` and `logs/kernel` directories under the working copy for command records and diagnostics. Allow several hours. Unlike the reference runs, this driver runs fresh replay and export sequentially.

If compilation is interrupted after successful generation and before regression tests begin, wait for the worker processes to exit and run `bash verification/run.sh resume`. The driver checks source and object hashes before reuse. For other interruptions or any hash mismatch, start from a fresh extraction.

## Recreate the release archive

From an untouched `f38/` directory before installing dependencies or running tests, use

```bash
mkdir ../repacked
python3 -IB provenance/pack.py ../repacked
cmp ../f38-lean-v1.0.tar ../repacked/f38-lean-v1.0.tar
```

The [packer](../provenance/pack.py) checks file names and bytes against [the inventory](../provenance/RELEASE.json) and writes a sorted USTAR archive with fixed metadata. The external checksum covers the inventory itself.
