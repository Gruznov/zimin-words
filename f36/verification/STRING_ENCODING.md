# Two representations of the same proof

[lean4export](https://github.com/leanprover/lean4export/tree/bae5a4a9c1cddec1fd97a82907cb5be9da884b2d) produces stream A. The [converter](../lean/tools/kernel/constructors.py) expands string literals in stream B using `String.mk`, list constructors and `Char.ofNat`. Expression indices can change. Both streams include both proof branches.

The [structural check](../lean/tools/kernel/equivalence.py) compares ordered declaration groups, names, levels, types, bodies and recursor rules. The [direct check](../lean/tools/kernel/literal_equivalence.py) walks corresponding expression graphs from the declaration roots and decodes each expansion without using the structural hashes.

These string expressions differ from the packed numerical leaves encoding the witness. The [word reader](../lean/tools/kernel/recover.py) reconstructs the six-letter word independently from each stream, preserving leaf widths and chunk order. A letter change and a chunk swap exercise the reader on both representations. Matching the word alone cannot establish that the exported proof is valid, so the kernel script checks the complete streams separately.
