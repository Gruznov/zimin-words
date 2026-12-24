# Verification report

The least unavoidable length is 27595657. The greatest length of an avoiding word is 27595656. Lean proves both statements over `Fin 8`. The [alphabet client](Alphabet.lean) transfers them to any type equipped with a bijection to `Fin 8`.

[Reproduction instructions](README.md) · [Reference data](RUN.json) · [Object hashes](../provenance/OBJECTS.sha256)

## Two clean proof runs

The author run and a separate internal verification run completed on Linux x86-64 on 24 December 2026. Both used Lean 4.19.0, Mathlib commit `c44e0c8ee63ca166450922a373c7409c5d26b00b` and Python 3.12. The second run regenerated the proof from source. All 420 Lean objects and both exports matched the first successful run byte for byte.

| Measurement | Author run | Independent repeat |
|---|---:|---:|
| Main commands completed | 441/441 | 441/441 |
| Main elapsed time | 7 h 10 min 28 s | 7 h 14 min 7 s |
| Peak memory, main cgroup | 5.70 GiB | 5.66 GiB |
| Peak swap | 0 | 0 |

The runs used up to five workers for the data blocks. Fresh replay overlapped with export and other checks. The independent run took 7 h 21 min 7 s including the additional checks and waiting time. These measurements describe the reference machine.

An earlier invocation of `lean4checker --fresh` selected 412 modules because the checker treated `ZiminF38` as a prefix. It exited before replay. The successful runs used [a single import module](../lean/l8/Replay.lean). The proof source was unchanged.

## What was checked

| Check | Result in each clean run |
|---|---|
| Lean objects | 418 project modules in the public import, one separate control module and one replay client |
| Logical axiom audit | 32686 project theorems and 17146 ordinary definitions |
| Public types | All 14 matched the separately compiled specification |
| Fresh Lean replay | `lean4checker --fresh -v l8.Replay` succeeded |
| Strict nanoda checks | 55470 declarations accepted in each encoding |
| Certificate readback | 3151 pages, 52096 records, 757 insertions at 752 positions |
| Negative controls | 12 incorrect theorem types and 9 certificate or route errors rejected |
| Additional comparisons | 36688 matching Python and Lean results across five suites |

Fresh replay checks the declarations in the imported environment with the Lean kernel starting from an empty environment. The axiom audit separates compiler-generated specializations from the logical closures. The only axioms used in the theorem and ordinary definition closures are `propext`, `Classical.choice` and `Quot.sound`.

The independent Rust kernel nanoda checks the dependencies of [14 theorem roots](../lean/l8/roots.txt), including the three least-element results. The first encoding preserves 38 string literals. The second spells them out with constructors. A structural comparison covered all 54871 declaration groups. Both runs used four nanoda threads and rejected any axiom outside the same three-element list.

The [reference specification](kernel/Reference.lean) imports only the word and semantic definitions from the project. The [dependency check](kernel/paths.py) compares the exported types with the reference and follows the proof values back to both bounds. Each of the three proofs of minimality reaches all 3151 page guards and the sharp rank-six estimate. The upper bound has no dependency on the lower certificate.

## The supplied example

The example has 27595656 letters. A direct scan found 16250448 occurrences of inclusion-minimal returns with 8508984 distinct spellings. No two identical returns had a nonempty gap. The checker also found a forbidden factor in all sixteen one-letter extensions. This is a separate finite check of the file. The formal existence proof does not specify the bytes of its witness.

| Data | SHA-256 |
|---|---|
| ASCII example, no newline | `30acacbfb59f5f5aa7869b848b554f6dc53981dfabf73ef0d95f73054a1eb4c2` |
| Sequence of 19-byte records | `373b142b3583ea34cd01f274a8f054effff76ab66228274943d4a9e122c5607d` |
| Export with string literals | `054ddfccd3061442ee08842b99d2d17f212fe9ca03c153de13741e522922cee2` |
| Export with constructors | `ce59dde54c516790ccdecc8fe8598dd5dd301eabc7074fcd7094384e03c85033` |

## Checks on this distribution

The distribution preserves the 82 stored build modules. The portable generators reproduced the other 338 Lean sources and both JSON data files byte for byte. A short test on Linux used a fresh extraction and the pinned dependency cache. It verified the example and rebuilt 28 objects from source.

Separate tests of the distributed clients used the previously checked objects. The public contract, the alphabet proof, the axiom audit, the deliberate type errors and the 36688 comparisons passed. The portable export reader rebuilt its isolated reference and checked both existing streams, including their equivalence, proof paths, page and route data and the nine negative controls.

The full fresh replay and nanoda results come from the two clean proof runs described above. A full build from the release archive and a fresh download of the dependencies were outside the distribution tests.
