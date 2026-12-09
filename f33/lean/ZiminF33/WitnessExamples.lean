import ZiminF33.Witness

/-!
# Boundary examples for the normalization and the checker
-/

namespace ZiminF33.WitnessExamples

/-- Letters `a, b, c` are `0, 1, 2`. Accepted: `a⁶`, `abaaba`, and `aabaa`, where the only repeated
block `aa` has an empty `B`. -/
theorem accepted :
    checkFree ([0, 0, 0, 0, 0, 0] : List Letter) = true ∧
    checkFree ([0, 1, 0, 0, 1, 0] : List Letter) = true ∧
    checkFree ([0, 0, 1, 0, 0] : List Letter) = true := by decide +kernel

/-- Rejected: `a⁷` (`x` occurs in `B`, and `B = C`), `abacaba`, `cabacaba` (the second copy ends at the last
letter), and `abcabcabcab`. -/
theorem rejected :
    checkFree ([0, 0, 0, 0, 0, 0, 0] : List Letter) = false ∧
    checkFree ([0, 1, 0, 2, 0, 1, 0] : List Letter) = false ∧
    checkFree ([2, 0, 1, 0, 2, 0, 1, 0] : List Letter) = false ∧
    checkFree ([0, 1, 2, 0, 1, 2, 0, 1, 2, 0, 1] : List Letter) = false := by decide +kernel

/-- `abcabcabcab` is a `Z₃`-instance with `A = ab`, `B = C = c` … -/
theorem long_instance : Instance 3 ([0, 1, 2, 0, 1, 2, 0, 1, 2, 0, 1] : List Letter) :=
  instance_three_iff.mpr ⟨[0, 1], [2], [2], by decide, by decide, by decide, rfl⟩

/-- … but the whole word is not of the form `xBxCxBx`: it begins with `a` and ends with `b`. So
`contains_three_iff` has to speak about factors. -/
theorem long_instance_not_normal : ¬ ∃ (x : Letter) (B C : List Letter),
    [0, 1, 2, 0, 1, 2, 0, 1, 2, 0, 1] = [x] ++ B ++ [x] ++ C ++ [x] ++ B ++ [x] := by
  rintro ⟨x, B, C, h⟩
  have first : (0 : Letter) = x := Option.some.inj (congrArg List.head? h)
  have last : (1 : Letter) = x := Option.some.inj ((congrArg List.getLast? h).trans List.getLast?_concat)
  exact absurd (first.trans last.symm) (by decide)

/-- No letter can be added to the witness on either side without the checker finding a `Z₃`. -/
theorem witness_not_extended : ∀ x : Letter,
    checkFree (x :: witness) = false ∧ checkFree (witness ++ [x]) = false := by decide +kernel

end ZiminF33.WitnessExamples
