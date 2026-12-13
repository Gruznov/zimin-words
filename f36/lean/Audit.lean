import ZiminF36.L1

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
