import ZiminF37.Words

namespace ZiminF37

abbrev Letter := Fin 7

def encodeLetter (x : Letter) : Char := Char.ofNat ('a'.toNat + x.val)

def UnavoidableAt (N : Nat) : Prop :=
  ∀ w : List Letter, w.length = N → Contains 3 w

def MorphicUnavoidableAt (N : Nat) : Prop :=
  ∀ w : List Letter, w.length = N → ∃ v, MorphicInstance 3 v ∧ Factor v w

theorem unavoidableAt_iff_morphic (N : Nat) :
    UnavoidableAt N ↔ MorphicUnavoidableAt N := by
  simp only [UnavoidableAt, MorphicUnavoidableAt, Contains, instance_iff_morphic (show 1 ≤ 3 by decide)]

variable {α : Type*}

/-- The whole image of ABACABA occurs consecutively, allowing arbitrary exterior contexts. -/
theorem contains_iff_explicit (w : List α) :
    Contains 3 w ↔ ∃ A B C : List α, A ≠ [] ∧ B ≠ [] ∧ C ≠ [] ∧
      Factor (A ++ B ++ A ++ C ++ A ++ B ++ A) w := by
  constructor
  · rintro ⟨v, hv, h⟩
    obtain ⟨A, B, C, ha, hb, hc, rfl⟩ := instance_three_iff.mp hv
    exact ⟨A, B, C, ha, hb, hc, h⟩
  · rintro ⟨A, B, C, ha, hb, hc, h⟩
    exact ⟨_, instance_three_iff.mpr ⟨A, B, C, ha, hb, hc, rfl⟩, h⟩

theorem morphic_iff_explicit (w : List α) :
    (∃ v, MorphicInstance 3 v ∧ Factor v w) ↔
      ∃ A B C : List α, A ≠ [] ∧ B ≠ [] ∧ C ≠ [] ∧
        Factor (A ++ B ++ A ++ C ++ A ++ B ++ A) w := by
  simpa only [Contains, instance_iff_morphic (show 1 ≤ 3 by decide)] using contains_iff_explicit w

end ZiminF37
