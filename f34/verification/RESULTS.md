# Verification of the four-letter proof

Lean establishes `ZiminF34.f_3_4` and `ZiminF34.f_3_4_morphic`. In each formulation, 1099 is the least length that forces a contiguous instance of the third Zimin pattern over a four-letter alphabet. The witness has length 1098.

## Reproduction on 10 December 2026

**PASS.** The proof and checkers were built and run on x86-64 Linux. The source distribution used for the run came from reader commit `dac8eee5176f9330fd1d5ec53b2052e6938ce1bb`. Its Git archive had SHA-256 `65e88002f9c8c06d9b8c0800488e041f8b79f3b4de2a22d455df2627122795d7`. All 118 transferred files were checked against that snapshot. The final distribution adds the verification receipt and file manifest and updates reader documentation and citation metadata. All 105 execution inputs are byte-identical to the files used for this run. The detached checksum accompanying the tar identifies the final archive. [Execution inputs](../provenance/EXECUTION_INPUTS.sha256) · [File manifest](../provenance/RELEASE.json) · [Machine-readable run record](RUN.json)

| Check | Result on the extracted package |
|---|---|
| Clean build | 77 modules built from source, 128 examples elaborated and 34 type/axiom queries checked. Reverse export from the Lean value recovered all 1098 bytes of the supplied witness. |
| Fresh Lean replay | `lean4checker --fresh ZiminF34.Exact` completed. The import closure comprised 2123 modules, including all 76 project modules used by `Exact` and its witness. The 77th project file is the root wrapper. |
| Independent Rust kernel | nanoda checked 8616 declarations reachable from the twelve result roots and printed exactly `propext`, `Quot.sound` and `Classical.choice`. |
| String representation | All 8019 ordered declaration groups matched in the original and constructor-form streams, including their types and bodies. The conversion expanded 39 string literals. |
| Statement and dependency checks | The comparison on the constructor stream matched twelve theorem types and 541 declarations from the combined references, including seventeen project definitions. The isolated statement reference itself contained 515 declarations. |
| Negative controls | The checker rejected an altered proof term and an axiom outside the permitted set. The semantic comparison detected a changed definition, a changed theorem type and a mutation of the actual upper-bound statement. The string check detected a single-character substitution. |

The initial launch stopped during toolchain preflight because a host wrapper intercepted the Lean executable. A new extraction ran with the pinned native Lean binary. All project objects were compiled in that extraction. The build used matching dependency checkouts and caches, checked their locked revisions, and the setup script built the three verification tools from their pinned sources. Checked-out dependencies, the installed Lean toolchain and the Rust toolchain were prerequisites for this run. [Reproduction commands](README.md)

| Command | Exit | Wall time (s) | CPU time (s) | Peak process-tree RSS (GiB) |
|---|---:|---:|---:|---:|
| Toolchain preflight in the initial extraction | 1 | 0.238 | 0.117 | 0.037 |
| `bash verification/build.sh` (new extraction) | 0 | 800.343 | 726.357 | 2.725 |
| `bash verification/setup-kernels.sh` | 0 | 59.165 | 55.992 | 1.102 |
| `bash verification/kernel.sh` | 0 | 1113.134 | 1111.814 | 2.623 |

Times and sampled process-tree memory describe this run. The public record includes the preflight attempt, command outcomes and hashes of the checked outputs. [Run record](RUN.json)

## Identifying the proof inputs

| Object | Bytes | SHA-256 |
|---|---:|---|
| Witness | 1098 | `7196230b0aa1ddbc93968b54d5d3b831a82ae720eeafd8abac17cfd5b479a3ab` |
| Original proof export | 47,749,988 | `261c336ced19b73b2cb36d5e0bcd45eaa633dfc05f05abb7a91f0c57bd855ad1` |
| Constructor-form export checked by nanoda | 47,818,470 | `a6d094364b17b1163672fa6304aea09c213d8033ade382216c4ceea7c22dc9c0` |

The accepted source formalization is commit `b466731fc92082b401056c16d259b1d6591bdec7`. Its earlier acceptance check produced the same witness and export digests. Both runs observed the pinned nanoda failure on the original raw string encoding. A separate structural comparison verified Lean 4.19’s constructor expansion across declaration types and bodies before nanoda checked the resulting stream. [String representation](STRING_ENCODING.md)

## Versions and scope

| Component | Pinned version or revision |
|---|---|
| Lean | 4.19.0, `6caaee842e9495688c1567e78c0e68dbb96942aa` |
| Mathlib | `c44e0c8ee63ca166450922a373c7409c5d26b00b` |
| lean4checker | `e11f65c651edd58d68ba260015d2bfde5102cd7f` |
| lean4export | `bae5a4a9c1cddec1fd97a82907cb5be9da884b2d` |
| nanoda | `0da9f98feadd3a0a2ef4b3dbcf52a298a6fef929` |
| Rust and Cargo | 1.94.0 |

Fresh replay uses Lean's own kernel and rechecks safe total declarations. The pinned replay tool skips unsafe and partial declarations. Nanoda uses an independent implementation in Rust to check the exported dependency closure of the twelve result roots. The isolated semantic reference supplies statements for comparison and is outside the proof's import path. The kernel implementations, exporter, built-in reduction rules, string conversion and structural checker, statement comparison, hashes and execution environment are part of the trust assumptions.
