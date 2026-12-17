import ZiminF37

/-! L1/L2 regression checks through the public L8 import, including all the original
audited helper statements and both ends of a 512-letter range. -/

open ZiminF37

example : (witness.take 0).length = 0 ∧ Free 3 (witness.take 0) := free_prefix 0 (by decide)
example : (witness.take 1).length = 1 ∧ Free 3 (witness.take 1) := free_prefix 1 (by decide)
example : (witness.take 6).length = 6 ∧ Free 3 (witness.take 6) := free_prefix 6 (by decide)
example : (witness.take 7).length = 7 ∧ Free 3 (witness.take 7) := free_prefix 7 (by decide)
example : (witness.take 511).length = 511 ∧ Free 3 (witness.take 511) := free_prefix 511 (by decide)
example : (witness.take 512).length = 512 ∧ Free 3 (witness.take 512) := free_prefix 512 (by decide)
example : (witness.take 513).length = 513 ∧ Free 3 (witness.take 513) := free_prefix 513 (by decide)
example : (witness.take 1735691).length = 1735691 ∧ Free 3 (witness.take 1735691) := free_prefix 1735691 (by decide)
example : (witness.take 1735692).length = 1735692 ∧ Free 3 (witness.take 1735692) := free_prefix 1735692 (by decide)

#check ZiminF37.witness_spelling
#print axioms ZiminF37.witness_spelling
#check ZiminF37.witness_length
#print axioms ZiminF37.witness_length
#check ZiminF37.unavoidableAt_iff_morphic
#print axioms ZiminF37.unavoidableAt_iff_morphic
#check ZiminF37.contains_iff_explicit
#print axioms ZiminF37.contains_iff_explicit
#check ZiminF37.morphic_iff_explicit
#print axioms ZiminF37.morphic_iff_explicit
#check ZiminF37.free_of_covered
#print axioms ZiminF37.free_of_covered
#check ZiminF37.literal_canonical
#print axioms ZiminF37.literal_canonical
#check ZiminF37.Controls.empty_free
#print axioms ZiminF37.Controls.empty_free
#check ZiminF37.Controls.six_a_free
#print axioms ZiminF37.Controls.six_a_free
#check ZiminF37.Controls.seven_a_morphic
#print axioms ZiminF37.Controls.seven_a_morphic
#check ZiminF37.Controls.abaaba_touching
#print axioms ZiminF37.Controls.abaaba_touching
#check ZiminF37.Controls.abacaba_separated
#print axioms ZiminF37.Controls.abacaba_separated
#check ZiminF37.Controls.abcabdabcab_morphic
#print axioms ZiminF37.Controls.abcabdabcab_morphic
#check ZiminF37.Controls.alphabet_encoding
#print axioms ZiminF37.Controls.alphabet_encoding
#check ZiminF37.instance_iff_morphic
#print axioms ZiminF37.instance_iff_morphic
#check ZiminF37.contains_three_iff
#print axioms ZiminF37.contains_three_iff
#check ZiminF37.pilot0
#print axioms ZiminF37.pilot0
#check ZiminF37.pilot1
#print axioms ZiminF37.pilot1
#check ZiminF37.pilot14
#print axioms ZiminF37.pilot14
#check ZiminF37.pilot2789
#print axioms ZiminF37.pilot2789
#check ZiminF37.pilot3389
#print axioms ZiminF37.pilot3389
#check ZiminF37.pilotAdjacent
#print axioms ZiminF37.pilotAdjacent
#check ZiminF37.seamAnchor
#print axioms ZiminF37.seamAnchor
#check ZiminF37.firstBlock_some_append
#print axioms ZiminF37.firstBlock_some_append
#check ZiminF37.coveredStarts_of_strict
#print axioms ZiminF37.coveredStarts_of_strict
#check ZiminF37.coveredStarts_compose
#print axioms ZiminF37.coveredStarts_compose
#check ZiminF37.covered_of_starts
#print axioms ZiminF37.covered_of_starts
#check ZiminF37.boundary508
#print axioms ZiminF37.boundary508
#check ZiminF37.boundary518
#print axioms ZiminF37.boundary518
#check ZiminF37.badAnchor508
#print axioms ZiminF37.badAnchor508
#check ZiminF37.truncated508
#print axioms ZiminF37.truncated508
#check ZiminF37.longBlock7381
#print axioms ZiminF37.longBlock7381
#check ZiminF37.spill1428479
#print axioms ZiminF37.spill1428479
#check ZiminF37.touch1735175
#print axioms ZiminF37.touch1735175
#check ZiminF37.rightEdge
#print axioms ZiminF37.rightEdge
#check ZiminF37.gapRejected
#print axioms ZiminF37.gapRejected
#check ZiminF37.noMoreReturns
#print axioms ZiminF37.noMoreReturns
#check ZiminF37.witness_free
#print axioms ZiminF37.witness_free
#check ZiminF37.lower_bound
#print axioms ZiminF37.lower_bound
#check ZiminF37.lower_bound_morphic
#print axioms ZiminF37.lower_bound_morphic
#check ZiminF37.free_prefix
#print axioms ZiminF37.free_prefix
#check ZiminF37.witness_all_starts
#print axioms ZiminF37.witness_all_starts
#check ZiminF37.coverage_length
#print axioms ZiminF37.coverage_length
#check ZiminF37.witness_exhausted
#print axioms ZiminF37.witness_exhausted
#check ZiminF37.witness_checked
#print axioms ZiminF37.witness_checked
#check ZiminF37.excludes_shorter_upper
#print axioms ZiminF37.excludes_shorter_upper
#check ZiminF37.Lower.countPair
#print axioms ZiminF37.Lower.countPair
#check ZiminF37.Lower.origin
#print axioms ZiminF37.Lower.origin
#check ZiminF37.Lower.leftAt
#print axioms ZiminF37.Lower.leftAt
#check ZiminF37.Lower.stepAt
#print axioms ZiminF37.Lower.stepAt
#check ZiminF37.Lower.rightAt
#print axioms ZiminF37.Lower.rightAt
#check ZiminF37.Lower.ofBuffer
#print axioms ZiminF37.Lower.ofBuffer
#check ZiminF37.Lower.join
#print axioms ZiminF37.Lower.join
