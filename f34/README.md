# A Lean proof of the four-letter Zimin threshold $f(3,4)=1099$

Every word of length 1099 over a fixed four-letter alphabet contains a contiguous factor $ABACABA$, where $A$, $B$ and $C$ are nonempty words. Their images may coincide, and the ambient word may use fewer than four letters. There is a word of length 1098 over the same alphabet with no such factor. Its prefixes supply an avoiding word of every smaller length. Thus 1099 is the least length that forces an instance of the third Zimin pattern.

The verification report identifies the source snapshot, the checks run on the distribution and the proof exports checked by the kernels. [Verification results](verification/RESULTS.md)

This proof package accompanies the project on exact thresholds for the third Zimin pattern. The paper is being prepared separately.

## Read the proof

All declarations below belong to the Lean namespace `ZiminF34`; the alphabet is `Fin 4`. Import `ZiminF34.Exact` or the project root `ZiminF34` to use the result.

| Declaration | What it proves |
|---|---|
| `witness_spelling` | Re-encoding the Lean witness recovers the entire supplied string. |
| `lower_bound` | An explicit word of length 1098 avoids $Z_3$. |
| `upper_bound` | Every four-letter word avoiding $Z_3$ has length at most 1098. |
| `free_prefix` | The witness supplies an avoiding word of each length from 0 to 1098. |
| `unavoidableAt_iff` | For every natural number $N$, all four-letter words of length $N$ contain $Z_3$ if and only if $1099\le N$. |
| `f_3_4` | `IsLeast {N \| UnavoidableAt N} 1099`, using the recursive definition of containment. |
| `f_3_4_morphic` | The same least-length statement using nonerasing morphisms directly. |

The upper proof starts with an arbitrary avoiding word. It decomposes its runs, scans repeated return blocks and assigns nonnegative losses to their chains. An exact identity first gives a length budget of 1108. The compatibility of short chain ends, organized as the edges of two copies of $K_4$, forces at least ten units of loss and reduces the bound to 1098. The final theorem has no additional graph or catalogue assumptions. [Upper-bound argument](lean/ZiminF34/L6/Balance.lean) · [Threshold theorems](lean/ZiminF34/Exact.lean)

The lower proof checks a supplied word of 1098 letters against an interval certificate. Lean proves the certificate criterion for an arbitrary anchor function and checks the concrete certificate. The witness is stored as exactly 1098 ASCII bytes, without a trailing newline. [Witness](lean/ZiminF34/word1098.txt) · [Witness proof](lean/ZiminF34/Witness.lean) · [Certificate theorem](lean/ZiminF34/Cover.lean)

The [proof guide](PROOF.md) follows the main argument through the files. The [source manifest](provenance/RELEASE.json) identifies the accepted source of each included file and any packaging changes.

## Reproduce the checks

The package pins Lean 4.19.0, Mathlib and the external checker sources. From a fresh extraction of `f34/`, follow the prerequisites in the verification guide, then run:

```bash
bash verification/build.sh
bash verification/setup-kernels.sh
bash verification/kernel.sh
```

The verification procedure builds the proof from source, replays `ZiminF34.Exact` using Lean's kernel, exports all twelve result roots and checks that export using the Rust kernel nanoda. [Verification guide](verification/README.md)

The pinned nanoda revision does not directly reduce Lean 4.19 string literals in this export. The verification route expands 39 literal expressions into their standard Lean constructors and separately checks that every type and body is preserved under this expansion. The exact stream checked by nanoda is also compared with an isolated reference for the statements and definitions. [String representation](verification/STRING_ENCODING.md) · [Verification results](verification/RESULTS.md)

## Citation and licences

Cite Mikhail Gruznov, *A Lean proof of the four-letter Zimin threshold f(3,4) = 1099*, version 1.0. The archive is distributed with a detached SHA-256 checksum. [Citation metadata](CITATION.cff)

Lean sources and verification programs use Apache License 2.0. The plain-text witness, reader documentation and verification reports use Creative Commons Attribution 4.0 International. The [licensing file](LICENSING.md) gives the full scope and source credits.

## Use of AI systems

Large language models were used extensively in this project. Mikhail Gruznov directed the project. Astra developed the Lean formalization and verification tools. Separate Pro sessions reviewed the mathematical statements and proof implementation and carried out acceptance checks. Lean and nanoda checked the formal proof terms. These computational checks and the status of the public package are described in the [verification results](verification/RESULTS.md).

The shared word semantics and several generic lemmas derive from the [ternary proof package](https://github.com/Gruznov/zimin-words/blob/f33-v1.0/f33/README.md) and its earlier binary development. Their source credits are preserved in [LICENSING.md](LICENSING.md).
