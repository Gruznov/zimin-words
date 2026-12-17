# Verification report

The reference run completed on 17 December 2026 on Linux x86-64. The exact threshold is 1735693 in both formulations. The longest avoiding word has length 1735692. [Reference measurements and fingerprints](RUN.json) · [Instructions](README.md)

## Original full run

A clean, single-worker run with Lean 4.19.0, Mathlib commit `c44e0c8ee63ca166450922a373c7409c5d26b00b` and Python 3.12 completed all 457 steps in 57926 seconds. Peak aggregate resident memory across the monitored process tree was about 4.16 GiB. The sum of resident sizes may count shared pages more than once. These measurements describe the reference machine.

| Check | Result |
|---|---|
| Modules | 323 in the closure of `ZiminF37.Exact` plus the public wrapper |
| Project declarations audited | 29021 theorems and 8074 ordinary definitions |
| Public types | All 12 matched the isolated statement reference |
| Top-level processes | 376 successful exits and 81 expected Lean rejections, each with the required diagnostic |
| Fresh Lean replay | `lean4checker --verbose --fresh ZiminF37.Exact` completed |
| Strict nanoda checks | 42885 declarations accepted independently in each of two encodings |
| Readback from each stream | 1735692 letters, 1032687 anchor keys, 3390 ordered ranges and 3389 joins |

The audit separates compiler-generated specializations from the logical theorem and definition closures. The only axioms used in those closures and admitted in the exports are `propext`, `Classical.choice` and `Quot.sound`. All public theorem types and the factor and morphism definitions were checked. Additional negative controls include changing a threshold or a letter, permitting erasure and adding an undischarged hypothesis.

## Scope of the two kernels

Fresh replay sends the imported declarations and those of the target module through the Lean kernel starting from an empty environment. The independent Rust implementation nanoda checks an export containing the dependencies of 51 selected theorem roots, including the 12 public results, and the audited definitions. The two environments have different scopes.

The first stream preserves literal strings. The second expands them into constructors. Structural comparison covered 38 literal strings and every expression in both streams. Both nanoda runs used strict axiom rejection and a single worker.

| Data | SHA-256 |
|---|---|
| Literal witness | `9650c842b9ebb1496e92cee8539eb9b79ef3d80a374c42084c3d537b121f1d0c` |
| Packed anchor table | `6519b575e889681f077c7f23b992000070dfe166d7e0fd027473c4865524d560` |
| Export with string literals | `c516697eb88e56be402cd1a67405a5b3a1d01a96698d4a36d27866ce41e7fbfd` |
| Export with constructors | `346273628d59aa245063337668000d66174771035bc836a579ab111a6a28a40f` |

## Independent review and distribution

The review checked the complete execution record, assembled 322 previously verified objects from the two proof branches and rebuilt the final module and wrapper. All 324 objects and both newly generated streams matched the original run byte for byte. The theorem types, proof paths, interval arguments, witness and anchor table were read back separately. Both final least-element proofs depend on the lower and upper arguments. The upper argument is independent of the witness. The additional [alphabet transport proof](Alphabet.lean) was checked separately from the public export.

The source distribution preserves the 321 stored proof modules byte for byte. Three more modules are regenerated during the build. The launcher stages the inputs without access to a source repository. The distributed worker adds a short test and adjusts result labels. The actual proof, the full sequence of checks, the kernel commands and the statement comparison code are unchanged.

The release test used a fresh extraction and the pinned dependency cache. It exercised the first 31 steps, including all keys and the first 20 modules. The short test preceded the English translation of the negative test descriptions and comments. The test statements and proof terms are unchanged. The full 457-step run, fresh replay and nanoda figures above come from the original proof run. They were not rerun from the distribution. No completed proof objects or export streams are included in this archive.
