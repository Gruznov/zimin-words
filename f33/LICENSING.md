# Licences for this proof package

The following licences apply to this proof package. The copyright and licence notices on previously published material continue to apply.

| Material | Public licence |
|---|---|
| Lean sources (including the generated Lean representations of the certificate and witness), scripts, build configuration, dependency pins and checker configuration | [Apache License 2.0](LICENSES/Apache-2.0.txt) |
| The plain-text witness and certificate in `data/`, reader documentation, citation and provenance metadata, and verification reports and logs produced by this project | [Creative Commons Attribution 4.0 International](LICENSES/CC-BY-4.0.txt) |

For attribution of this package, use Mikhail Gruznov, the title and version in [CITATION.cff](CITATION.cff), and identify modifications to the material reused.

## Source credits

The morphic definitions and proofs in `lean/ZiminF33/Words.lean` generalize material from Mikhail Gruznov's Apache-2.0-licensed binary formalization. The ternary development generalizes the alphabet from `Bool` to an arbitrary type and specializes the threshold to `Fin 3`. [Original source](https://github.com/Gruznov/zimin-f42/blob/f380ec1d8b00074b8de0bd8fc92b8289fe05556d/lean/Zimin/Words.lean) · [Original licence scope](https://github.com/Gruznov/zimin-f42/blob/f380ec1d8b00074b8de0bd8fc92b8289fe05556d/LICENSES.md)

The declaration-order checker and the statement comparator derive from the project's earlier verification of the binary result. The order checker uses the original algorithm. The statement comparator selects the ternary roots and compares the primitive declarations against Lean's initial environment.

External dependencies, fetched at build time, carry their own upstream licences and notices. The canonical texts of these licences are available from the [Apache Software Foundation](https://www.apache.org/licenses/LICENSE-2.0.txt) and [Creative Commons](https://creativecommons.org/licenses/by/4.0/legalcode.txt).
