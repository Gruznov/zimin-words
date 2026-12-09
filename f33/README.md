# A Lean proof of the ternary Zimin threshold $f(3,3)=151$

Every word of length 151 over a fixed three-letter alphabet contains a contiguous factor $ABACABA$, where $A$, $B$ and $C$ are nonempty words. The three words may coincide and the ambient word may use fewer than three letters. There is a word of length 150 over the same alphabet with no such factor. Its prefixes supply an avoiding word of every smaller length. Thus 151 is the least length that forces an instance of $Z_3=x_1x_2x_1x_3x_1x_2x_1$.

This proof package is released separately from the planned paper on exact thresholds for the third Zimin pattern. The paper is in preparation.

## Read the proof

All theorem names below belong to the Lean namespace `ZiminF33`. The alphabet is `Fin 3`.

| Declaration | What it proves |
|---|---|
| `lower_bound` | An explicit word of length 150 avoids $Z_3$. |
| `upper_bound` | Every ternary word avoiding $Z_3$ has length at most 150. |
| `unavoidableAt_iff` | For each natural number $N$, every ternary word of length $N$ contains $Z_3$ if and only if $151\le N$. |
| `f_3_3` | `IsLeast {N \| UnavoidableAt N} 151`, using the recursive definition of containment. |
| `f_3_3_morphic` | The same least-length statement using nonerasing morphisms directly. |

For the upper bound, a finite automaton tracks the occurrences of 39 short words. In a word avoiding $Z_3$, the window for each of the 39 words can open at most once. An integer certificate verifies one inequality for each of the three letters at each of 6,397 states. Summing the inequalities along the path followed by a word bounds its length by the initial potential 6 plus the total window weight 144. Lean checks all 19,191 transitions in 25 pages and proves the general argument. [Upper bound](lean/ZiminF33/UpperBound.lean) · [Window argument](lean/ZiminF33/Automaton/OneOpening.lean)

For the lower bound, a verified checker finds no forbidden factor in the supplied 150-letter word. The final module combines the two bounds and proves that the recursive and morphic formulations agree. [Witness](data/w150.txt) · [Witness proof](lean/ZiminF33/Witness.lean) · [Threshold theorems](lean/ZiminF33/Exact.lean)

A short [guide to the proof](PROOF.md) follows the argument through the Lean files.

## Reproduce the checks

From the extracted `f33/` directory, follow the prerequisites in the verification guide, then run these commands in order.

```bash
bash verification/build.sh
bash verification/setup-kernels.sh
bash verification/kernel.sh
```

The formalization pins Lean 4.19.0 and the Mathlib revision in the Lake manifest. The independent Rust kernel nanoda checks the dependency closure of 11 result declarations. A separate comparison checks their statements against a frozen reference. [Verification guide](verification/README.md) · [Verification results](verification/RESULTS.md)

## Citation and licences

Cite this snapshot as Mikhail Gruznov, *A Lean proof of the ternary Zimin threshold f(3,3) = 151*, software and proof data, version 1.0 (2026). Use the versioned release link when citing this package; the detached checksum identifies the accompanying archive. [Version 1.0](https://github.com/Gruznov/zimin-words/releases/tag/f33-v1.0) · [Citation metadata](CITATION.cff) · [Licences and source credits](LICENSING.md) · [Source manifest](provenance/RELEASE.json)

## Use of AI systems

Large language models were used extensively in this project. Mikhail Gruznov directed the project. Claude Opus implemented the Lean formalization. Astra assisted with proof planning, reviewed the implementation and carried out separate verification runs. Lean and nanoda checked the formal proof terms; these checks are described in the [verification results](verification/RESULTS.md).

## Related work

The ternary result arose during the investigation that also determined the binary threshold $f(4,2)=18615$. The [related binary work](https://github.com/Gruznov/zimin-f42/releases/tag/v2.5) is available as a separate paper and proof package.
