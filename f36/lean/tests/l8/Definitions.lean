import ZiminF36

/-! The alphabet, the encoding, the semantic definitions, the source text and the witness, read
through the public import `ZiminF36`. Each `example` holds by unfolding the accepted L1 definitions
(`Iff.rfl`, `rfl`) or by kernel evaluation of small closed terms. The independent comparison of the
same definitions with the isolated specification is part of the kernel stage. -/

open ZiminF36

example : Letter = Fin 6 := rfl
example (x : Letter) : encodeLetter x = Char.ofNat ('a'.toNat + x.val) := rfl
example : ([0, 1, 2, 3, 4, 5] : List Letter).map encodeLetter = ['a', 'b', 'c', 'd', 'e', 'f'] := by
  decide +kernel

example (n : Nat) (w : List Letter) : Free n w ↔ ¬ Contains n w := Iff.rfl
example (n : Nat) (w : List Letter) : Contains n w ↔ ∃ v, Instance n v ∧ Factor v w := Iff.rfl
example (v w : List Letter) : Factor v w ↔ ∃ a b, w = a ++ v ++ b := Iff.rfl
example (w : List Letter) : Instance 0 w ↔ False := Iff.rfl
example (w : List Letter) : Instance 1 w ↔ w ≠ [] := Iff.rfl
example (n : Nat) (w : List Letter) :
    Instance (n + 2) w ↔ ∃ v c, Instance (n + 1) v ∧ c ≠ [] ∧ w = v ++ c ++ v := Iff.rfl
example (n : Nat) (w : List Letter) :
    MorphicInstance n w ↔ ∃ h : Nat → List Letter, (∀ i < n, h i ≠ []) ∧ (zimin n).flatMap h = w :=
  Iff.rfl
example : zimin 3 = [0, 1, 0, 2, 0, 1, 0] := rfl
example (N : Nat) : UnavoidableAt N ↔ ∀ w : List Letter, w.length = N → Contains 3 w := Iff.rfl
example (N : Nat) :
    MorphicUnavoidableAt N ↔ ∀ w : List Letter, w.length = N → ∃ v, MorphicInstance 3 v ∧ Factor v w :=
  Iff.rfl

example : witness = literalTree.word := rfl
example : source = String.mk literalTree.chars := rfl
example : witness.map encodeLetter = source.toList := witness_spelling
example : witness.length = 125274 := witness_length
example : source.toList.length = 125274 := by
  rw [← witness_spelling, List.length_map, witness_length]
