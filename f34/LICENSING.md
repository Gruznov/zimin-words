# Licences for this proof package

The following licences apply to this proof package. The copyright and licence notices on previously published material continue to apply.

| Material | Public licence |
|---|---|
| Lean sources, including generated Lean representations of the witness and interval certificate; scripts; build configuration; dependency pins; and checker configuration | [Apache License 2.0](LICENSES/Apache-2.0.txt) |
| The plain-text witness at `lean/ZiminF34/word1098.txt`, any separately supplied certificate data produced by this project, reader documentation, citation and provenance metadata, and verification reports and logs produced by this project | [Creative Commons Attribution 4.0 International](LICENSES/CC-BY-4.0.txt) |

For attribution of this package, use Mikhail Gruznov, the title and version in [CITATION.cff](CITATION.cff), and identify modifications to the material reused.

## Source credits

The generic files `Words.lean`, `Window.lean`, `Normal.lean` and `CheckFree.lean` in `lean/ZiminF34/` derive from the corresponding Apache-2.0-licensed `ZiminF33` files in the [ternary proof package](https://github.com/Gruznov/zimin-words/tree/f33-v1.0/f33/lean/ZiminF33). Their mathematical contents are retained, with the namespace and imports changed to `ZiminF34`. The four-letter upper proof uses its own chain argument. The ternary automaton and ternary exact theorem are not dependencies of this formalization. [Ternary licence scope](https://github.com/Gruznov/zimin-words/blob/f33-v1.0/f33/LICENSING.md)

The morphic definitions and proofs in `Words.lean` ultimately generalize material from Mikhail Gruznov's Apache-2.0-licensed binary formalization. [Original source](https://github.com/Gruznov/zimin-f42/blob/f380ec1d8b00074b8de0bd8fc92b8289fe05556d/lean/Zimin/Words.lean) · [Original licence scope](https://github.com/Gruznov/zimin-f42/blob/f380ec1d8b00074b8de0bd8fc92b8289fe05556d/LICENSES.md)

The declaration-order checker and statement comparator derive from the project's earlier verification of the binary and ternary results. The four-letter verification selects twelve result roots and compares the primitive declarations against Lean's initial environment. The source manifest records the file-level origins and changes.

External dependencies, fetched at build time, carry their own upstream licences and notices. This package does not relicense those dependencies or their declarations in generated proof exports. The canonical texts of the package licences are available from the [Apache Software Foundation](https://www.apache.org/licenses/LICENSE-2.0.txt) and [Creative Commons](https://creativecommons.org/licenses/by/4.0/legalcode.txt).
