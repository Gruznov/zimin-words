# Verification results

All three reader commands completed successfully on a fresh x86-64 Linux extraction. Dependencies were fetched from the public revisions in the manifest, including 775 files from the Mathlib cache. All project objects and all three checking tools were built in that extraction. [Machine-readable results](RUN.json) · [Reproduction instructions](README.md)

| Check | Measured result |
|---|---|
| Source build | 79 project modules in the exact proof, 2126 modules in its imported environment. The default wrapper and two boundary-test support modules bring the local object count to 82. |
| Literal and certificate | 10630 ASCII bytes, no newline. Both generators reproduced their distributed Lean files. Lean's output, the distributed word and the independent reference literal agreed byte for byte. |
| Public import and controls | 166 positive Lean examples across the supplied test sources, including ten compiled through the standard import. Five length-149 words realize both extreme splits and all three intermediate splits of 220. Four expected failing Lean examples were rejected with their intended diagnostics. |
| Types and axioms | 23 declarations audited. The union of their axioms is exactly `propext`, `Classical.choice`, and `Quot.sound`. |
| Fresh Lean replay | `lean4checker --verbose --fresh ZiminF35.Exact` completed with exit 0 in 489.132 seconds. |
| Full export | 12 result roots, 7472 declaration groups and 8052 declarations. |
| String preservation | 35 literal expressions in the original, zero in constructor form. The independent stream comparator matched the ordered groups and every type and body. |
| Rust kernel | Strict single-thread nanoda checked all 8052 declarations in the constructor-form stream in 53.982 seconds. The original literal representation produced the expected reduction failure. |
| Statement audit | 629 declarations in the combined reference comparison, including 17 project definitions. The audit checked root types, required theorem bodies, dependency reachability and declaration order on the bytes accepted by nanoda. |
| Negative controls | Corrupted proof body, unauthorized axiom, substituted definition, changed theorem type, incorrect upper-bound type and altered witness character all produced the expected rejections. |

**SHA-256 digests**

| Object | SHA-256 |
|---|---|
| Raw witness | `2744a8a3179a6fa6f439ebf6cee2243eea0867ec3eee43b6d3bde2963769dd44` |
| Original twelve-root export | `b861a302b59b3437e8713ca6c1e4c86f22a1d35d7b4a353041bb33a2b2a77ac7` |
| Constructor-form export checked by nanoda and by the statement comparison | `fdd8a4b9539a2d761cdab94023ea9914ff3286fb3c3443af3b640fdba0cecf30` |

## Measured resources

| Phase | Child CPU, s | Wall time, s | Peak sampled process-tree RSS, bytes |
|---|---:|---:|---:|
| Lean distribution setup | 5.672 | 7.726 | 30,613,504 |
| Source build and controls | 537.985 | 588.910 | 3,232,747,520 |
| Tool builds | 58.652 | 64.596 | 1,074,696,192 |
| Fresh replay, export, nanoda and comparison | 607.376 | 652.050 | 3,227,463,680 |

The four measured phases totalled 1209.685 CPU seconds and 1313.282 wall seconds. At most one Lean, exporter or checker process ran at once. The observed peak working-directory allocation was 3,081,515,008 bytes. This includes the extracted Lean distribution, dependencies copied or built under the project, proof objects and generated evidence. System packages and external rustup or download caches lie outside this measure. The source build emitted tactic-style linter suggestions. The reader scripts write build and kernel records under `.verification/` and a tool inventory in `.tools/tools.json` by default. The measurements above and `RUN.json` describe the recorded run. They include resource measurements from a separate monitor. Local timings will vary.

The input archive recorded in `RUN.json` was frozen before the explanatory documents and results were added. All 122 execution inputs are byte-identical in the final distribution. Use [the execution manifest](../provenance/EXECUTION_INPUTS.sha256) to check those files and the detached checksum to check the complete release archive.
