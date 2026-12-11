# Rebuilding and checking the proof

Use a fresh extraction on 64-bit Linux in a directory on a filesystem that supports hard links. Install Bash 4+, Python 3.12+, Git, curl, a C compiler and linker, tar, GNU time at `/usr/bin/time`, coreutils and `cmp` from diffutils. Provide Rust/Cargo 1.94.0 or rustup. Allow several GiB for Lean, dependency objects, temporary exports and tool builds. The scripts set a 256 MiB soft stack limit, so the hard limit must allow at least that much. Lean and Lake are pinned to the Lean 4.19.0 distribution. Download the tar archive and its detached checksum from the [release](https://github.com/Gruznov/zimin-words/releases/tag/f35-v1.0) into the same directory. With elan installed, run the following commands there.

```bash
elan toolchain install leanprover/lean4:v4.19.0
sha256sum -c f35-lean-v1.0.tar.sha256
tar -xf f35-lean-v1.0.tar
cd f35
bash verification/build.sh
bash verification/setup-kernels.sh
bash verification/kernel.sh
```

## Source build

The build verifies both input manifests. It regenerates the entire anchor tree and all range obligations and compares them with the distributed Lean sources. It rejects a changed witness letter and a trailing newline. It fetches the dependency revisions in the Lake manifest and obtains the Mathlib cache for the actual imports. An optional absolute `F35_PACKAGES` directory may contain trusted, clean checkouts of the pinned external dependencies with matching compiled caches. Every project object is rebuilt from source. [Dependencies](../lean/lake-manifest.json) · [Executable inputs](../provenance/EXECUTION_INPUTS.sha256)

The script inventories the imports of `ZiminF35.Exact`, checks that its 79 project modules are exactly the computed closure and excludes tests and the independent reference. It compiles the standard import and two boundary-test support modules as well. Controls exercise semantics, the extremes of the estimates and the four public theorems under both entry points. Three false strengthenings of the pair bounds and a wrong witness length must produce the expected Lean diagnostic. The audit checks 23 declarations and permits only `propext`, `Classical.choice` and `Quot.sound`. Lean then prints the witness, which must match the text file and the independently supplied literal byte for byte. Inspect `.verification/build/` for the reports, object hashes, controls, import list, axiom output and recovered word. [Entry test](../lean/tests/Entry.lean) · [Axiom queries](../lean/tests/l7/Audit.lean)

## Checking tools

| Tool | Revision |
|---|---|
| [lean4checker](https://github.com/leanprover/lean4checker) | `e11f65c651edd58d68ba260015d2bfde5102cd7f` |
| [lean4export](https://github.com/leanprover/lean4export) | `bae5a4a9c1cddec1fd97a82907cb5be9da884b2d` |
| [nanoda_lib](https://github.com/ammkrn/nanoda_lib) | `0da9f98feadd3a0a2ef4b3dbcf52a298a6fef929` |
| [Mathlib](https://github.com/leanprover-community/mathlib4) | `c44e0c8ee63ca166450922a373c7409c5d26b00b` |

The setup script builds the tools under `.tools/` and records compiler identities, source revisions and binary digests. Both setup and kernel checking accept an absolute `F35_TOOLS` override. The kernel stage checks the setup receipt and the digests of the locally built project objects. It executes `lean4checker --verbose --fresh ZiminF35.Exact`. This is a fresh replay using Lean's kernel. The independent kernel is nanoda, implemented in Rust.

## Export and independent reference

The exporter starts from these twelve declarations in the namespace `ZiminF35`.

```
witness_spelling       witness_length            witness_free
lower_bound            lower_bound_morphic       upper_bound
free_prefix            unavoidableAt_iff         unavoidableAt_iff_morphic
morphicUnavoidableAt_iff   f_3_5                 f_3_5_morphic
```

The reference is compiled in an isolated object directory whose search path excludes project proof objects. It specifies the types and definitions independently, including the literal and the coding of letters. Root placeholders in the reference belong only to that separate comparison environment. Standard axioms and required primitives are exported separately from Lean's initial environment. The comparator checks the root types, definitions and declaration order, inventories every declaration, and requires proof bodies for the named lemmas. A dependency traversal traces the final conclusions back to the witness and upper bound. [Reference](audit/L7Reference.lean) · [Export comparison](l6_export_audit.py) · [Dependency traversal](reach.py)

The original export and its constructor representation are compared independently at every declaration. Nanoda checks the constructor stream in strict single-thread mode. The statement comparison reads exactly the same digest-verified bytes. Controls include a valid proof, a corrupted proof body, an extra axiom, a type change, a well-typed change of definition, a wrong upper-bound type and a one-character witness change. The kernel and comparison stages require the *intended* diagnostic for each rejection. Reports and commands are written under `.verification/kernel/`. Each complete rerun needs a new extraction. [String encoding](STRING_ENCODING.md) · [Result summary](RESULTS.md)
