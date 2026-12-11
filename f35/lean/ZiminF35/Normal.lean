import ZiminF35.Window

/-!
# `Z₃` with a one-letter `A`

A word contains `Z₃` iff it has a factor `xBxCxBx` with a single letter `x` and nonempty `B`, `C`. For
`A = xT` the instance `ABACABA` is `x(TB)x(TC)x(TB)x` followed by `T`, so the normalized instance is a
prefix of it and `T` moves into the right context. This is a statement about factors: the whole word
`abcabcabcab` is a `Z₃`-instance (`A = ab`) but not of the form `xBxCxBx`. The letter `x` may occur in
`B`, and `B` and `C` may be equal.
-/

namespace ZiminF35

variable {α : Type*}

theorem contains_three_iff {w : List α} :
    Contains 3 w ↔ ∃ (x : α) (B C : List α), B ≠ [] ∧ C ≠ [] ∧
      Factor ([x] ++ B ++ [x] ++ C ++ [x] ++ B ++ [x]) w := by
  constructor
  · rintro ⟨v, hv, a, b, rfl⟩
    obtain ⟨A, B, C, hA, hB, hC, rfl⟩ := instance_three_iff.mp hv
    obtain ⟨x, T, rfl⟩ := List.exists_cons_of_ne_nil hA
    exact ⟨x, T ++ B, T ++ C, by simp [hB], by simp [hC], a, T ++ b, by simp [List.append_assoc]⟩
  · rintro ⟨x, B, C, hB, hC, h⟩
    exact ⟨_, instance_three_iff.mpr ⟨[x], B, C, by simp, hB, hC, rfl⟩, h⟩

end ZiminF35
