# Verification results for f33-v1.0

**Result: PASS.** The checked [theorems](../lean/ZiminF33/Exact.lean) establish that every ternary word of length 151 contains a contiguous nonerasing instance of $Z_3$, while an explicit word of length 150 avoids it. Thus $f(3,3)=151$.

## Tested material and separate runs

The author's RC1 run and a separate independent release verification run on 9 December 2026 both completed all 14 recorded stages with exit code 0. Both began with a fresh extraction of `f33-lean-rc1.tar` (645,120 bytes), whose SHA-256 is:

```text
6915826c62df5e051b18d69499d5c293fa89279e236ec780aa353870db4fe221
```

The independent run reproduced the author's four exports byte for byte and the same semantic report. The archive and its 79 original files remained unchanged throughout that run.

Release `f33-v1.0` retains the tested proof, data, executable scripts, dependency pins and frozen reference. Changes from RC1 concern release documentation, licensing and packaging metadata. The final archive is identified by its accompanying detached checksum.

## Recorded checks

| Check | Result |
|---|---|
| Build and data | The project built from source. All 6,397 states, 19,191 transitions and 150 witness letters were checked. All 28 generated Lean files, including 25 certificate pages, matched byte for byte. The independent data checker returned 150 for both bounds. |
| Axiom audit | 470 project theorems and 278 other safe constants passed. The audit skipped 1,063 internal, unsafe compiler auxiliaries. |
| Lean kernel replay | `lean4checker --fresh ZiminF33.Exact` replayed the imported declarations with Lean's kernel and exited 0. |
| Export | All four exports matched [EXPORTS.sha256](EXPORTS.sha256). The proof export contains 18,675,020 bytes. |
| Independent kernel | The Rust implementation nanoda checked 4,743 declarations reachable from 11 result roots, with a strict permitted-axiom list, and exited 0. |
| Meaning and order | 505 declarations matched the frozen reference and initial environment, including result types, containment definitions and the witness. All 27 special names present in the proof matched Lean's initial environment. The order check passed for 4,258 declaration groups. |
| Four controls | A valid example passed. nanoda rejected a corrupt proof body and an unpermitted axiom. A well-typed theorem about a changed definition passed the kernel and failed the separate meaning check. |

## Independent run: environment and resources

The independent run used x86-64 Linux, Lean 4.19.0, Lake 5.0.0, Rust/Cargo 1.94.0 and the revisions in the [verification guide](README.md). All nine locked dependencies came from public repositories. The official Mathlib cache was used; the project and all three verification tools were built anew.

| Stage | Wall, seconds | CPU, seconds | Max RSS, GiB |
|---|---:|---:|---:|
| Source build, data and audit | 272.676 | 178.780 | 2.287 |
| Fresh Lean kernel replay | 355.830 | 354.341 | 1.834 |
| nanoda | 43.144 | 43.027 | 0.338 |

The complete recorded run spanned 745 seconds of wall time; measured CPU time summed across its 14 stages was 624.394 seconds. CPU is user plus system time measured by Linux `wait4`; Max RSS is the largest reported process footprint, not simultaneous memory across the process tree. Initial environment preparation is excluded. These measurements belong to the independent run, not the author's run.

## Trust assumptions and reproduction

The permitted axioms are `propext`, `Classical.choice` and `Quot.sound`. The kernel implementations, exporter, comparison scripts, built-in arithmetic and string operations, and execution environment remain trusted. The semantic reference is compiled in isolation; its 11 statement placeholders never enter the proof environment. nanoda's `Unable to print axioms` diagnostic concerns optional pretty-printing after checking and is not a typechecking failure.

The [guide](README.md) provides the public dependencies and commands needed to repeat these checks from this package.
