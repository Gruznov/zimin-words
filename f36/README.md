# A Lean proof of the six-letter Zimin threshold f(3,6) = 125275

Over a fixed alphabet of six letters, every word of length **125275 or more** contains the third Zimin pattern. The [explicit word](compat-01/ports.txt) of length **125274** avoids it. Its prefixes give counterexamples at every smaller length, including zero.

An occurrence is a contiguous factor $ABACABA$. The images $A,B,C$ are nonempty words and can coincide. A word can use any subset of the alphabet, represented in Lean by `Fin 6`. For example, seven copies of one letter already form an instance.

The upper bound applies to an arbitrary avoiding word. Reading it in both directions lets us bound the sum of its two rank-four payments by 78336. The two length balances then give $2|w| \le 172212 + 78336 = 250548$. [Proof guide](PROOF.md)

## Main theorems

Both `import ZiminF36` and `import ZiminF36.Exact` provide the following [theorems](lean/ZiminF36/Exact.lean) in the namespace `ZiminF36`.

| Name | Statement |
|---|---|
| `unavoidableAt_iff` | For every natural $N$, recursive unavoidability at length $N$ holds exactly when $125275 \le N$. |
| `morphicUnavoidableAt_iff` | The same equivalence for nonerasing morphisms. |
| `f_3_6` | The set of unavoidable lengths has least element 125275. |
| `f_3_6_morphic` | The same least element for the morphic definition. |

## Reproduce the proof

In a fresh copy of this directory on Linux x86-64, with the [prerequisites](verification/README.md) installed, run

```bash
bash verification/build.sh
bash verification/setup-kernels.sh
bash verification/kernel.sh
```

The first command builds the proof from source. The next two prepare the checkers and run fresh Lean replay, independent Rust kernel checks and statement comparisons. See the [verification report](verification/RESULTS.md) for the scope of the tests performed on this distribution.

## Authorship and use of AI systems

Mikhail Gruznov directed the research and is the author of the proof package. Large language models contributed extensively. Astra worked on the lower-bound formalization and verification programs and prepared the release materials. Claude Opus developed the formal upper bound, the final threshold theorems and their checks. Separate Pro sessions independently reviewed the mathematical arguments and checked the Lean development. The verification scripts use Lean and the independent Rust kernel nanoda.

Cite Mikhail Gruznov, *A Lean proof of the six-letter Zimin threshold f(3,6) = 125275*, version 1.0. [Citation metadata](CITATION.cff) · [Licences and credits](LICENSING.md) · [File inventory](provenance/RELEASE.json)
