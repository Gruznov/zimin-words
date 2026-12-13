import ZiminF36.L2

open ZiminF36

example : witness.map encodeLetter = source.toList := witness_spelling
example : witness.length = 125274 := witness_length
example (N : Nat) : UnavoidableAt N ↔ MorphicUnavoidableAt N := unavoidableAt_iff_morphic N

example {α : Type} (w : List α) : Contains 3 w ↔
    ∃ A B C : List α, A ≠ [] ∧ B ≠ [] ∧ C ≠ [] ∧
      Factor (A ++ B ++ A ++ C ++ A ++ B ++ A) w := contains_iff_explicit w

example {α : Type} (w : List α) : (∃ v, MorphicInstance 3 v ∧ Factor v w) ↔
    ∃ A B C : List α, A ≠ [] ∧ B ≠ [] ∧ C ≠ [] ∧
      Factor (A ++ B ++ A ++ C ++ A ++ B ++ A) w := morphic_iff_explicit w

example (w : List Letter) (anchor : List Letter → Nat) (h : covered anchor 0 w = true) :
    Free 3 w := free_of_covered anchor h

example : coveredStarts anchor 512 0 (witness.drop 0) = true := pilot0
example : coveredStarts anchor 512 512 (witness.drop 512) = true := pilot1
example : coveredStarts anchor 512 1536 (witness.drop 1536) = true := pilot3
example : coveredStarts anchor 512 49152 (witness.drop 49152) = true := pilot96
example : coveredStarts anchor 346 124928 (witness.drop 124928) = true := pilot244
example : coveredStarts anchor 1024 0 (witness.drop 0) = true := pilotAdjacent

example : firstBlock (witness.drop 501) = some seamBlock := boundary501
example : firstBlock (witness.drop 512) = some seamBlock := boundary512
example : anchor seamBlock = 501 := seamAnchor
example : coveredStarts badAnchor 1 501 (witness.drop 501) = false := badAnchor501
example : firstBlock ((witness.drop 501).take 11) = none ∧
    strictStarts anchor 1 501 ((witness.drop 501).take 11) = false := truncated501
example : firstBlock (witness.drop 1718) = some longBlock := longBlock1718
example : longBlock.length = 33 := by decide

#check ZiminF36.seamAnchor
#print axioms ZiminF36.seamAnchor
#check ZiminF36.witness_spelling
#print axioms ZiminF36.witness_spelling
#check ZiminF36.witness_length
#print axioms ZiminF36.witness_length
#check ZiminF36.literal_canonical
#print axioms ZiminF36.literal_canonical
#check ZiminF36.unavoidableAt_iff_morphic
#print axioms ZiminF36.unavoidableAt_iff_morphic
#check ZiminF36.contains_iff_explicit
#print axioms ZiminF36.contains_iff_explicit
#check ZiminF36.morphic_iff_explicit
#print axioms ZiminF36.morphic_iff_explicit
#check ZiminF36.free_of_covered
#print axioms ZiminF36.free_of_covered
#check ZiminF36.firstBlock_some_append
#print axioms ZiminF36.firstBlock_some_append
#check ZiminF36.coveredStarts_of_strict
#print axioms ZiminF36.coveredStarts_of_strict
#check ZiminF36.coveredStarts_compose
#print axioms ZiminF36.coveredStarts_compose
#check ZiminF36.covered_of_starts
#print axioms ZiminF36.covered_of_starts
#check ZiminF36.pilot0
#print axioms ZiminF36.pilot0
#check ZiminF36.pilot1
#print axioms ZiminF36.pilot1
#check ZiminF36.pilot3
#print axioms ZiminF36.pilot3
#check ZiminF36.pilot96
#print axioms ZiminF36.pilot96
#check ZiminF36.pilot244
#print axioms ZiminF36.pilot244
#check ZiminF36.pilotAdjacent
#print axioms ZiminF36.pilotAdjacent
#check ZiminF36.boundary501
#print axioms ZiminF36.boundary501
#check ZiminF36.boundary512
#print axioms ZiminF36.boundary512
#check ZiminF36.badAnchor501
#print axioms ZiminF36.badAnchor501
#check ZiminF36.truncated501
#print axioms ZiminF36.truncated501
#check ZiminF36.longBlock1718
#print axioms ZiminF36.longBlock1718
#check ZiminF36.Controls.empty_free
#print axioms ZiminF36.Controls.empty_free
#check ZiminF36.Controls.six_a_free
#print axioms ZiminF36.Controls.six_a_free
#check ZiminF36.Controls.seven_a_morphic
#print axioms ZiminF36.Controls.seven_a_morphic
#check ZiminF36.Controls.abaaba_touching
#print axioms ZiminF36.Controls.abaaba_touching
#check ZiminF36.Controls.abacaba_separated
#print axioms ZiminF36.Controls.abacaba_separated
#check ZiminF36.Controls.abcabdabcab_morphic
#print axioms ZiminF36.Controls.abcabdabcab_morphic
#check ZiminF36.Controls.alphabet_encoding
#print axioms ZiminF36.Controls.alphabet_encoding

example : Free 3 witness := witness_free
example : ∃ w : List Letter, w.length = 125274 ∧ Free 3 w := lower_bound
example : ∃ w : List Letter, w.length = 125274 ∧ ¬ ∃ v, MorphicInstance 3 v ∧ Factor v w :=
  lower_bound_morphic
example (N : Nat) (hN : N ≤ 125274) :
    (witness.take N).length = N ∧ Free 3 (witness.take N) := free_prefix N hN
example : coveredStarts anchor 125274 0 witness = true := witness_all_starts
example : covered anchor 0 witness = true := witness_checked

-- The two assertions (exact prefix length and avoidance) are tested at each boundary.
example : (witness.take 0).length = 0 ∧ Free 3 (witness.take 0) := free_prefix 0 (by decide)
example : (witness.take 1).length = 1 ∧ Free 3 (witness.take 1) := free_prefix 1 (by decide)
example : (witness.take 6).length = 6 ∧ Free 3 (witness.take 6) := free_prefix 6 (by decide)
example : (witness.take 7).length = 7 ∧ Free 3 (witness.take 7) := free_prefix 7 (by decide)
example : (witness.take 511).length = 511 ∧ Free 3 (witness.take 511) := free_prefix 511 (by decide)
example : (witness.take 512).length = 512 ∧ Free 3 (witness.take 512) := free_prefix 512 (by decide)
example : (witness.take 513).length = 513 ∧ Free 3 (witness.take 513) := free_prefix 513 (by decide)
example : (witness.take 1024).length = 1024 ∧ Free 3 (witness.take 1024) := free_prefix 1024 (by decide)
example : (witness.take 125273).length = 125273 ∧ Free 3 (witness.take 125273) := free_prefix 125273 (by decide)
example : (witness.take 125274).length = 125274 ∧ Free 3 (witness.take 125274) := free_prefix 125274 (by decide)

#check ZiminF36.witness_free
#print axioms ZiminF36.witness_free

#check ZiminF36.lower_bound
#print axioms ZiminF36.lower_bound

#check ZiminF36.lower_bound_morphic
#print axioms ZiminF36.lower_bound_morphic

#check ZiminF36.free_prefix
#print axioms ZiminF36.free_prefix

#check ZiminF36.witness_all_starts
#print axioms ZiminF36.witness_all_starts

#check ZiminF36.witness_checked
#print axioms ZiminF36.witness_checked

#check ZiminF36.Controls.endpoint315
#print axioms ZiminF36.Controls.endpoint315

#check ZiminF36.Controls.lastTwelve
#print axioms ZiminF36.Controls.lastTwelve

#check ZiminF36.Controls.gapOne
#print axioms ZiminF36.Controls.gapOne

#check ZiminF36.Controls.wrongOffset512
#print axioms ZiminF36.Controls.wrongOffset512
