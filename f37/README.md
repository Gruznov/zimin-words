# A Lean proof of the seven-letter Zimin threshold f(3,7) = 1735693

Every word of length **1735693 or more** over a seven-letter alphabet contains the third Zimin pattern. The [word supplied here](witness.txt) has length **1735692** and avoids it. Its prefixes give avoiding words of every smaller length, including the empty word.

An occurrence is a contiguous factor $ABACABA$ where $A,B,C$ are nonempty words. They may coincide. For example, seven copies of the same letter already contain the pattern. A word may use any subset of the alphabet.

## What to read first

- [Proof guide](PROOF.md) explains the counting argument, shows why a uniform allowance fails on a 26-letter word and describes how to check the extremal word.
- [Exact.lean](lean/ZiminF37/Exact.lean) combines the lower and upper bounds in four theorems with no unproved hypotheses.
- [Verification instructions](verification/README.md) cover the short test and the full source build, kernel replay and two checks with nanoda. [Results and scope](verification/RESULTS.md) distinguish the checks on this distribution from the original full proof run.

## Main statements

After building the proof, `import ZiminF37` or `import ZiminF37.Exact` exposes these theorems in the namespace `ZiminF37`.

| Theorem | Statement |
|---|---|
| `unavoidableAt_iff` | Every word of length exactly $N$ contains the pattern if and only if $1735693\le N$. |
| `morphicUnavoidableAt_iff` | The same criterion using nonerasing morphisms. |
| `f_3_7` | The set of unavoidable lengths has least element 1735693. |
| `f_3_7_morphic` | The set defined using morphisms has the same least element. |

The Lean development uses `Fin 7`. A separate [client proof](verification/Alphabet.lean) gives both extremal lengths for any alphabet equipped with a bijection to `Fin 7`.

## Authorship and use of AI systems

Mikhail Gruznov is the author of this proof package. He selected the research goals, directed the investigation, decided which approaches to pursue and coordinated the development and verification of the result. He takes responsibility for the published material.

Large language models contributed to the mathematical constructions, proof strategies, computational experiments, search algorithms, Lean formalization, verification software and release documentation.

OpenAI's Astra helped develop the mathematical arguments and construct the extremal word. Astra 6.3 wrote the Lean proofs of both bounds, combined them into the exact threshold theorems and developed the associated verification programs.

ChatGPT Pro supplied the scaled table of 32 premiums used in the upper bound. Separate Pro sessions reviewed the mathematical arguments, examined the formal statements and their dependencies, checked the computational evidence and ran additional verification programs. These reviews were part of the internal research process. Pro also prepared the release materials.

The Lean kernel checked the formal proof. A separate kernel implementation in Rust, nanoda, independently checked two encodings of the exported declarations. The [verification report](verification/RESULTS.md) describes the scope of each check and the axioms used. This package includes the proof sources and the data needed to reproduce the result.

[Citation metadata](CITATION.cff) · [Licences and credits](LICENSING.md) · [File inventory](provenance/RELEASE.json)
