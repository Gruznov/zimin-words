# Why the threshold is 151

The third Zimin pattern is `ABACABA`. An occurrence is a contiguous factor in which each variable stands for a nonempty word. Distinct variables may stand for the same word. The alphabet is `Fin 3`, and each word may use any subset of its letters. The formal definitions and their equivalence appear in [Words.lean](lean/ZiminF33/Words.lean).

## The upper bound of 150

Start with an arbitrary word avoiding the pattern. If a block of the form `xBx` with nonempty `B` occurs twice with at least one letter between the copies, the two copies and the gap form an occurrence of `ABACABA`. This restricts the distance between successive occurrences of the same block.

The proof tracks 39 short blocks. Each is either three copies of one letter, or has the form `xBx` with no `x` inside `B`. As it reads a word, an automaton keeps a short suffix and records which blocks have an open window, together with the age of each window. A matching block opens a window if its window was closed. The distance restriction, together with the possible overlaps of these blocks, proves `one_opening` — each of the 39 windows opens at most once in an avoiding word. A block can occur several times during its window. [Overlap.lean](lean/ZiminF33/Overlap.lean) · [OneOpening.lean](lean/ZiminF33/Automaton/OneOpening.lean)

A certificate assigns a nonnegative potential to each table row visited by the run and a nonnegative weight to each catalogue block. Every letter read satisfies the local inequality

```text
1 ≤ potential before − potential after + sum of weights of windows opened at this step.
```

Adding these inequalities cancels the intermediate potentials. The final potential is nonnegative, and each weight contributes at most once. The starting potential is 6 and the 39 weights sum to 144, giving a length of at most 150. [Indexed.lean](lean/ZiminF33/Certificate/Indexed.lean) · [Catalogue.lean](lean/ZiminF33/Certificate/Catalogue.lean) · [UpperBound.lean](lean/ZiminF33/UpperBound.lean)

To justify applying this calculation to every word, Lean checks the decoded successor state and the inequality for all three outgoing letters in each of 6,397 rows. The kernel checks all 19,191 transitions across 25 pages. The separate pilot module illustrates the checks on 61 rows. The upper bound uses the full set of pages. [Check.lean](lean/ZiminF33/Certificate/Check.lean) · [AllPages.lean](lean/ZiminF33/Certificate/AllPages.lean)

## A word attaining the bound

The [witness](data/w150.txt) gives 150 letters explicitly. Every occurrence of the pattern contains a factor `xBxCxBx` in which `x` is a single letter and both `B` and `C` are nonempty. The witness checker scans pairs of starts for the repeated block `xBx` with a nonempty gap. Lean proves that a successful check implies avoidance, then evaluates this check on the supplied word. Every prefix also avoids the pattern, giving a counterexample at each length from 0 to 150. In [Exact.lean](lean/ZiminF33/Exact.lean), `unavoidableAt_iff` combines these prefixes with the upper bound, and `f_3_3_morphic` identifies 151 as the least unavoidable length for nonerasing morphisms. [Normal.lean](lean/ZiminF33/Normal.lean) · [CheckFree.lean](lean/ZiminF33/CheckFree.lean) · [Witness.lean](lean/ZiminF33/Witness.lean)

## What the checks establish

The generators encode the supplied table and witness. Their required mathematical properties are proved in Lean. The imported proofs use only `propext`, `Classical.choice` and `Quot.sound`. Fresh replay uses Lean's own kernel. The independent Rust kernel nanoda checks the exported proof terms, while a separate comparison checks the statements and definitions against a frozen semantic reference. These checks rely on the kernel implementations (including their arithmetic), the exporter and their execution environments.
