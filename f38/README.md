# A Lean proof of the eight-letter Zimin threshold f(3,8) = 27595657

Every word of length **27595657 or more** over an eight-letter alphabet contains the third Zimin pattern. The maximum length of an avoiding word is **27595656**.

An occurrence is a contiguous factor $ABACABA$ where $A,B,C$ are nonempty words. Their lengths may differ and their values may coincide. For example, `aaaaaaa` is an occurrence with $A=B=C=a$. The alphabet is fixed, but a word may use any subset of its letters.

## What to read first

- The [proof guide](PROOF.md) explains how 52096 records certify the lower bound and why the upper bound needs special treatment at rank six.
- [Exact.lean](lean/ZiminF38/Exact.lean) combines the two bounds and proves the threshold for all lengths, including zero.
- The [verification instructions](verification/README.md) cover a short test, a clean build, fresh kernel replay and two checks with nanoda. The [report](verification/RESULTS.md) gives the scope of each check.

## The example and the existence theorem

[The example](witness.txt) is a single sequence of 27595656 ASCII letters from `a` to `h`, with no trailing newline. The [direct checker](verification/witness.py) verifies the sequence and finds an occurrence after adding any one letter at either end.

The Lean proof constructs a word from a certified collection of paths. It proves that one word of maximum length has avoiding prefixes of every shorter length. The theorem leaves the order of assembly unspecified and makes no claim that its witness is byte-for-byte identical to `witness.txt`.

## Main statements

After verification, `import ZiminF38` gives the following theorems in the namespace `ZiminF38`.

| Theorem | Statement |
|---|---|
| `free_length_iff` | An avoiding word of length $N$ exists exactly when $N\le 27595656$. |
| `longest_free` | The greatest avoidable length is 27595656. |
| `unavoidableAt_iff` | Every word of length $N$ contains the pattern exactly when $27595657\le N$. |
| `morphicUnavoidableAt_iff` | The same criterion holds for nonerasing morphisms. |
| `explicitAt_iff` | The same criterion holds for the explicit factor $ABACABA$. |
| `f_3_8`, `f_3_8_morphic`, `f_3_8_explicit` | The three sets of unavoidable lengths have the same least element, 27595657. |

The proof uses `Fin 8`. A separate [Lean client](verification/Alphabet.lean) transfers both extremal lengths to any type equipped with a bijection to `Fin 8`. The [public contract](lean/l8/Contract.lean) lists all 14 checked theorem types.

## Authorship and use of AI systems

Mikhail Gruznov is the author of this proof package. He selected the research goals, directed the investigation, decided which approaches to pursue and coordinated the development and verification of the result. He takes responsibility for the published material.

OpenAI language models assisted with the mathematical arguments, the construction of the example, computational experiments, Lean formalization, verification software and release documentation. Separate sessions reviewed the arguments, checked the formal statements and their dependencies, and repeated the computations. These checks formed part of the internal research process.

The Lean kernel checked the formal proofs. A separate Rust implementation, nanoda, checked two encodings of the exported declarations. The [verification report](verification/RESULTS.md) describes the checks and the axioms used.

[Citation metadata](CITATION.cff) · [Licences and credits](LICENSING.md) · [File inventory](provenance/RELEASE.json)
