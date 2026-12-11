# A Lean proof of the five-letter Zimin threshold f(3,5) = 10631

Fix a five-letter alphabet. Every word of length at least **10631** contains the third Zimin pattern $Z_3$. For every smaller length, including zero, there is a word that avoids $Z_3$.

An instance of $Z_3$ is a contiguous factor $ABACABA$, where $A,B,C$ are nonempty words that may coincide. A word may use any subset of the five letters.

The lower bound comes from an explicit avoiding word of length 10630. Each of its prefixes also avoids the pattern. For the upper bound, the proof reads an arbitrary avoiding word in both directions. Each of the 30 oriented rank-three orders in the forward reading pairs with its reverse in the backward reading. Each pair contributes at most 220, giving a combined bound of $30\cdot220=6600$. Combining the two length balances gives $2|w|\le21260$. [Witness](lean/ZiminF35/word10630.txt) · [Proof guide](PROOF.md)

## Main theorems

Both `import ZiminF35` and `import ZiminF35.Exact` provide these declarations in the namespace `ZiminF35`. [Theorem source](lean/ZiminF35/Exact.lean)

| Theorem | Statement |
|---|---|
| `unavoidableAt_iff` | For each $N$, recursive unavoidability at length $N$ is equivalent to $10631\le N$. |
| `morphicUnavoidableAt_iff` | The same equivalence for nonerasing morphisms. |
| `f_3_5` | 10631 is the least length with recursive unavoidability. |
| `f_3_5_morphic` | 10631 is the least length with morphic unavoidability. |

## Reproduce the proof

In a fresh extraction of this directory on Linux, using the prerequisites in the verification guide, run

```bash
bash verification/build.sh
bash verification/setup-kernels.sh
bash verification/kernel.sh
```

The first command builds the proof and checks the witness, controls, types, imports and axioms. The next two build the pinned checking tools, replay the combined root with Lean's kernel, and check its twelve-root export with the Rust kernel nanoda. An independent comparison checks the statements and definitions on the same bytes. [Verification guide](verification/README.md) · [String encoding](verification/STRING_ENCODING.md) · [Verification results](verification/RESULTS.md)

## Authorship and use of AI systems

Mikhail Gruznov directed the research and is the author of this proof package. Large language models were used extensively. Astra developed the Lean formalization and verification programs and prepared the release materials. Separate Pro sessions reviewed the mathematical statements and implementation, independently checked the formalization and edited the release documentation. Lean checked the proof terms using its kernel. Nanoda supplied a second kernel implementation in Rust. The accompanying paper is in preparation.

Cite Mikhail Gruznov, *A Lean proof of the five-letter Zimin threshold f(3,5) = 10631*, version 1.0. The distribution terms are Apache License 2.0 for source code and Creative Commons Attribution 4.0 International for the separately supplied witness, documentation, data and reports. [Citation metadata](CITATION.cff) · [Licence scope and credits](LICENSING.md) · [File inventory](provenance/RELEASE.json)
