# Rebuilding and checking the proof

The recorded run lists the exact proof inputs, outputs and checker versions. [Verification results](RESULTS.md)

Use a fresh extraction on 64-bit Linux. The build requires Bash 4 or later, Python 3.12 or later, Git, curl, a C compiler and linker, tar, GNU coreutils and the pinned Lean/Lake toolchain. The separate kernel setup uses Rust and Cargo 1.94.0. Have that version on `PATH`, or have rustup installed so the setup script can install it. Internet access is needed to fetch the public dependencies. Allow several GiB for Lean, Mathlib and the checking tools.

With elan installed, install the pinned Lean toolchain:

```bash
elan toolchain install leanprover/lean4:v4.19.0
```

Download the archive and its companion checksum to the same directory. Check the digest, extract the package and enter its root directory.

```bash
sha256sum -c f34-lean-v1.0.tar.sha256
tar -xf f34-lean-v1.0.tar
cd f34
```

Run the three scripts in order.

```bash
bash verification/build.sh
bash verification/setup-kernels.sh
bash verification/kernel.sh
```

Start from another fresh extraction when repeating the entire build. The build script refuses an existing `lean/.lake/build` or build-output directory. Prior project `.olean` files must not be used to replace compilation from the supplied sources.

## Source build

The source build checks the proof-input digests in `provenance/PROOF_FILES.sha256`, verifies all witness bytes, exercises four data mutations and checks the generated anchor file. It compiles all 77 project modules in dependency order, using one Lean process at a time, then runs the six control files containing 128 examples and the audit containing 34 type/axiom pairs. The final round trip exports the Lean witness and compares every byte with the supplied file. The witness input remains at `lean/ZiminF34/word1098.txt` so that the accepted `include_str` declaration and proof sources retain their original bytes.

The Lake manifest pins all nine public dependencies. Mathlib is fixed at `c44e0c8ee63ca166450922a373c7409c5d26b00b`. The build fetches the locked public checkouts and the needed Mathlib cache. Alternatively, set `F34_PACKAGES` to an absolute path containing the nine trusted dependency checkouts and their matching caches. The script copies the checkouts, checks their exact revisions and source cleanliness, and still builds the project's own objects in the new extraction. [Lake manifest](../lean/lake-manifest.json) · [File provenance](../provenance/RELEASE.json)

A successful build writes `RESULT.json`, the module inventory, all 77 project object hashes, the import and axiom transcripts and the recovered witness under `.verification/build/`. The kernel script requires this build report and checks the object hashes before using them.

## Separate checking tools

The setup script obtains these fixed tool revisions from their public repositories:

| Tool | Upstream | Revision |
|---|---|---|
| lean4checker | [leanprover/lean4checker](https://github.com/leanprover/lean4checker) | `e11f65c651edd58d68ba260015d2bfde5102cd7f` |
| lean4export | [leanprover/lean4export](https://github.com/leanprover/lean4export) | `bae5a4a9c1cddec1fd97a82907cb5be9da884b2d` |
| nanoda | [ammkrn/nanoda_lib](https://github.com/ammkrn/nanoda_lib) | `0da9f98feadd3a0a2ef4b3dbcf52a298a6fef929` |

`lean4checker` uses Lean's own kernel. nanoda is a separate kernel implementation in Rust. Both serve different verification roles.

The setup uses Cargo's locked dependency versions and records the tool revisions, compiler versions and binary hashes in `.tools/tools.json`. The subsequent kernel run checks those identities again.

## Full verification

The complete target is `ZiminF34.Exact`, which imports the upper proof and the literal witness. Checking only an intermediate upper-bound component does not cover the exact threshold.

The verification route includes the following obligations:

1. Replay the complete target with Lean's fresh kernel mode, recording its imported module closure and successful exit.
2. Export all twelve result roots and their dependencies from the newly compiled proof. Compile and export the fixed statement reference in a disjoint search path; its placeholders must never enter the proof environment.
3. Retain the original export and produce the constructor-form export required by the pinned nanoda version. Separately check all types and bodies under the documented literal expansion. [String representation](STRING_ENCODING.md)
4. Check the entire constructor stream with nanoda. Permit only `propext`, `Classical.choice` and `Quot.sound` and require rejection of any other axiom.
5. Compare the statements, their definitions and declaration order on that same stream against the fixed reference and Lean's initial declarations.
6. Exercise positive and negative controls for the checker, string conversion and statement comparison. A format error or resource timeout does not substitute for the intended negative result.

The verification report records the export digests, checker coverage and control outcomes. The commands use the files in this distribution and the pinned public dependencies. [Verification results](RESULTS.md)

## Stage outputs and directory options

The kernel script runs six stages. To invoke them separately, in the same order and with the same output directory, use:

```bash
set -e
for stage in fresh controls export normalize nanoda compare; do
  bash verification/kernel.sh "$stage"
done
```

Each stage writes its completion record only after its checks succeed. `commands.jsonl` records commands, exit codes, wall times and hashes of stdout and stderr. The output also preserves the import inventory, source and object identities, both forms of the exports, checker configurations, negative controls and comparison reports. These records describe the current run. They do not measure CPU time or peak memory.

| Environment variable | Purpose | Default |
|---|---|---|
| `F34_PACKAGES` | Optional trusted dependency checkouts and caches copied by the build | Fetch the locked public dependencies |
| `F34_BUILD_OUT` | Build report and audit outputs | `f34/.verification/build` |
| `F34_TOOLS` | Checker source checkouts and executables | `f34/.tools` |
| `F34_OUT` | Kernel verification evidence | `f34/.verification/kernel` |

Use absolute override paths. Preserve the same `F34_BUILD_OUT` and `F34_TOOLS` when moving from the build and tool setup to the kernel checks. A complete repeated kernel run requires a new `F34_OUT`; a repeated complete build requires a new extraction. Existing failed output is retained, and completed stages cannot be silently overwritten. The [stage reference](audit/README.md) describes the exact coverage and checks enforced by the kernel script.
