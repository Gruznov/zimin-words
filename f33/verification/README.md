# Rebuilding and checking the proof

Work on 64-bit Linux in a fresh extraction. Use Bash 4 or later, Python 3.12 or later, Git, curl, a C compiler/linker, tar and GNU coreutils (including sha256sum). Internet access is needed for the public dependencies. Have Lean and Lake on PATH. With elan installed, `elan toolchain install leanprover/lean4:v4.19.0` supplies both. Rust 1.94.0 and Cargo can be on PATH, or the checker setup can install that version using rustup. Allow several GiB for Lean, Mathlib and the checkers. As a timing reference, the independent release verification of this proof on Linux took about six minutes for fresh Lean replay and less than one minute for nanoda, in addition to the build.

If you received the detached checksum file with the archive, run `sha256sum -c f33-lean-v1.0.tar.sha256` in the archive directory. Then run:

```bash
tar -xf f33-lean-v1.0.tar
cd f33
bash verification/build.sh
bash verification/setup-kernels.sh
bash verification/kernel.sh
```

The first command script checks every input, runs six data controls, decodes the Lean representations, and regenerates the certificate, 25 page proofs, their assembly, and the witness in a temporary directory. It compares all 28 files byte for byte. It builds the proof from source with the page reductions scheduled individually and runs the axiom audit. The build downloads the pinned Git dependencies and the needed Mathlib cache. An optional absolute `F33_PACKAGES` may point to a trusted local directory containing only the nine locked dependency checkouts and their matching cached objects. The script copies the checkouts into a fresh `lean/.lake`, verifies each revision and checks for source changes. The proof project's own objects must be built in this extraction.

The second script checks out and builds these three tools. Cargo uses the nanoda lockfile.

| Tool | Upstream | Revision |
|---|---|---|
| lean4checker | [leanprover/lean4checker](https://github.com/leanprover/lean4checker) | `e11f65c651edd58d68ba260015d2bfde5102cd7f` |
| lean4export | [leanprover/lean4export](https://github.com/leanprover/lean4export) | `bae5a4a9c1cddec1fd97a82907cb5be9da884b2d` |
| nanoda | [ammkrn/nanoda_lib](https://github.com/ammkrn/nanoda_lib) | `0da9f98feadd3a0a2ef4b3dbcf52a298a6fef929` |

The project pins Mathlib at `c44e0c8ee63ca166450922a373c7409c5d26b00b`. [Lake manifest](../lean/lake-manifest.json)

The third script runs five stages in order. To save a separate log for each, use the following in place of its single invocation:

```bash
set -e
for step in fresh controls export nanoda compare; do
  bash verification/kernel.sh "$step" > "$step.log" 2>&1
done
```

`fresh` uses Lean's own kernel. `controls` exercises both the Rust checker and the statement comparison on four small cases. `export` exports the eleven result theorems from the freshly compiled proof, compiles the frozen reference in a disjoint search path, and exports axioms and primitives from bare Init. It checks all four digests against [EXPORTS.sha256](EXPORTS.sha256). `nanoda` checks the full proof export. `compare` compares the meaning of the eleven statements, the definitions on which they depend, and the order of declaration groups. Its machine-readable result is `meaning.json` in the kernel output directory.

Tool checkouts live in `.kernel-tools/` and exports in `.kernel-output/` by default. You can set absolute paths with `F33_TOOLS` and `F33_OUT`. Use a new output directory to repeat a complete kernel run. To repeat the entire build, start with a new extraction. [Recorded results](RESULTS.md)
