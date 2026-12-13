import ZiminF36

/-! External mathematical controls of the exact threshold, outside the proof closure. Only the public
import `ZiminF36` is used.

The threshold is derived again through the explicit decomposition
`w = L ++ A ++ B ++ A ++ C ++ A ++ B ++ A ++ R` with nonempty `A`, `B`, `C` and arbitrary contexts,
separately from the recursive and from the morphic semantics. The boundary values 0, 125273, 125274
(avoidable) and 125275, 125276 (unavoidable) are checked in all three forms, then arbitrary `N` below
and above the threshold. The universal bound is applied to the witness itself, the strengthening to
125273 and `UnavoidableAt 125274` are refuted directly by the witness, `UnavoidableAt 125275` is
obtained directly from the upper bound, and the minimality of 125274 and 125276 is refuted. -/

namespace ZiminF36.L8Controls
open ZiminF36

/-- Every word of length `N` over six letters has a contiguous image of `ABACABA`, written out. -/
def ExplicitAt (N : Nat) : Prop :=
  ∀ w : List Letter, w.length = N →
    ∃ L A B C R : List Letter, A ≠ [] ∧ B ≠ [] ∧ C ≠ [] ∧
      w = L ++ A ++ B ++ A ++ C ++ A ++ B ++ A ++ R

theorem factor_explicit (w : List Letter) :
    (∃ A B C : List Letter, A ≠ [] ∧ B ≠ [] ∧ C ≠ [] ∧ Factor (A ++ B ++ A ++ C ++ A ++ B ++ A) w) ↔
      ∃ L A B C R : List Letter, A ≠ [] ∧ B ≠ [] ∧ C ≠ [] ∧
        w = L ++ A ++ B ++ A ++ C ++ A ++ B ++ A ++ R := by
  constructor
  · rintro ⟨A, B, C, hA, hB, hC, L, R, h⟩
    exact ⟨L, A, B, C, R, hA, hB, hC, by simpa only [List.append_assoc] using h⟩
  · rintro ⟨L, A, B, C, R, hA, hB, hC, h⟩
    exact ⟨A, B, C, hA, hB, hC, L, R, by simpa only [List.append_assoc] using h⟩

/-- Recursive semantics in explicit form. -/
theorem contains_explicit (w : List Letter) :
    Contains 3 w ↔ ∃ L A B C R : List Letter, A ≠ [] ∧ B ≠ [] ∧ C ≠ [] ∧
      w = L ++ A ++ B ++ A ++ C ++ A ++ B ++ A ++ R :=
  (contains_iff_explicit w).trans (factor_explicit w)

/-- Morphic semantics in explicit form. -/
theorem morphic_explicit (w : List Letter) :
    (∃ v, MorphicInstance 3 v ∧ Factor v w) ↔ ∃ L A B C R : List Letter, A ≠ [] ∧ B ≠ [] ∧ C ≠ [] ∧
      w = L ++ A ++ B ++ A ++ C ++ A ++ B ++ A ++ R :=
  (morphic_iff_explicit w).trans (factor_explicit w)

theorem unavoidable_explicit (N : Nat) : UnavoidableAt N ↔ ExplicitAt N := by
  simp only [UnavoidableAt, ExplicitAt, contains_explicit]

theorem morphic_unavoidable_explicit (N : Nat) : MorphicUnavoidableAt N ↔ ExplicitAt N := by
  simp only [MorphicUnavoidableAt, ExplicitAt, morphic_explicit]

/-- The threshold in explicit form, from the recursive semantics. -/
theorem explicit_threshold (N : Nat) : 125275 ≤ N ↔ ExplicitAt N :=
  (unavoidableAt_iff N).symm.trans (unavoidable_explicit N)

/-- The threshold in explicit form, from the morphic semantics. -/
theorem explicit_threshold_morphic (N : Nat) : 125275 ≤ N ↔ ExplicitAt N :=
  (morphicUnavoidableAt_iff N).symm.trans (morphic_unavoidable_explicit N)

theorem boundary_recursive :
    ¬ UnavoidableAt 0 ∧ ¬ UnavoidableAt 125273 ∧ ¬ UnavoidableAt 125274 ∧
      UnavoidableAt 125275 ∧ UnavoidableAt 125276 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> rw [unavoidableAt_iff] <;> omega

theorem boundary_morphic :
    ¬ MorphicUnavoidableAt 0 ∧ ¬ MorphicUnavoidableAt 125273 ∧ ¬ MorphicUnavoidableAt 125274 ∧
      MorphicUnavoidableAt 125275 ∧ MorphicUnavoidableAt 125276 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> rw [morphicUnavoidableAt_iff] <;> omega

theorem boundary_explicit :
    ¬ ExplicitAt 0 ∧ ¬ ExplicitAt 125273 ∧ ¬ ExplicitAt 125274 ∧
      ExplicitAt 125275 ∧ ExplicitAt 125276 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> rw [← explicit_threshold] <;> omega

theorem below (N : Nat) (h : N < 125275) :
    ¬ UnavoidableAt N ∧ ¬ MorphicUnavoidableAt N ∧ ¬ ExplicitAt N := by
  refine ⟨?_, ?_, ?_⟩
  · rw [unavoidableAt_iff]
    omega
  · rw [morphicUnavoidableAt_iff]
    omega
  · rw [← explicit_threshold]
    omega

theorem above (N : Nat) (h : 125275 ≤ N) :
    UnavoidableAt N ∧ MorphicUnavoidableAt N ∧ ExplicitAt N :=
  ⟨(unavoidableAt_iff N).mpr h, (morphicUnavoidableAt_iff N).mpr h, (explicit_threshold N).mp h⟩

/-- The universal bound applied to the witness, and its exact length. -/
theorem witness_upper : witness.length ≤ 125274 ∧ witness.length = 125274 :=
  ⟨upper_bound witness witness_free, witness_length⟩

/-- The universal bound cannot be strengthened to 125273: the witness is a counterexample. -/
theorem threshold_sharp : ¬ ∀ w : List Letter, Free 3 w → w.length ≤ 125273 := by
  intro h
  have := h witness witness_free
  rw [witness_length] at this
  omega

/-- Directly from the lower branch: not every word of length 125274 contains `Z₃`. -/
theorem not_unavoidable_125274 : ¬ UnavoidableAt 125274 :=
  fun h => witness_free (h witness witness_length)

theorem not_morphic_unavoidable_125274 : ¬ MorphicUnavoidableAt 125274 := by
  intro h
  obtain ⟨w, length, free⟩ := lower_bound_morphic
  exact free (h w length)

/-- Directly from the upper branch: every word of length 125275 contains `Z₃`. -/
theorem unavoidable_125275 : UnavoidableAt 125275 := by
  intro w length
  by_contra free
  have := upper_bound w free
  omega

theorem not_least_125276 : ¬ IsLeast {N : Nat | UnavoidableAt N} 125276 := by
  intro h
  have := h.2 f_3_6.1
  omega

theorem not_least_125274 : ¬ IsLeast {N : Nat | UnavoidableAt N} 125274 :=
  fun h => not_unavoidable_125274 h.1

theorem not_least_morphic_125276 : ¬ IsLeast {N : Nat | MorphicUnavoidableAt N} 125276 := by
  intro h
  have := h.2 f_3_6_morphic.1
  omega

theorem not_least_morphic_125274 : ¬ IsLeast {N : Nat | MorphicUnavoidableAt N} 125274 :=
  fun h => not_morphic_unavoidable_125274 h.1

/-- Both components of both `IsLeast` statements, and uniqueness of the least element. -/
theorem least_components :
    125275 ∈ {N : Nat | UnavoidableAt N} ∧ 125275 ∈ lowerBounds {N : Nat | UnavoidableAt N} ∧
      125275 ∈ {N : Nat | MorphicUnavoidableAt N} ∧
      125275 ∈ lowerBounds {N : Nat | MorphicUnavoidableAt N} :=
  ⟨f_3_6.1, f_3_6.2, f_3_6_morphic.1, f_3_6_morphic.2⟩

theorem least_unique (M : Nat) (h : IsLeast {N : Nat | UnavoidableAt N} M) : M = 125275 :=
  h.unique f_3_6

theorem least_unique_morphic (M : Nat) (h : IsLeast {N : Nat | MorphicUnavoidableAt N} M) :
    M = 125275 :=
  h.unique f_3_6_morphic

end ZiminF36.L8Controls

#print axioms ZiminF36.L8Controls.factor_explicit
#print axioms ZiminF36.L8Controls.contains_explicit
#print axioms ZiminF36.L8Controls.morphic_explicit
#print axioms ZiminF36.L8Controls.unavoidable_explicit
#print axioms ZiminF36.L8Controls.morphic_unavoidable_explicit
#print axioms ZiminF36.L8Controls.explicit_threshold
#print axioms ZiminF36.L8Controls.explicit_threshold_morphic
#print axioms ZiminF36.L8Controls.boundary_recursive
#print axioms ZiminF36.L8Controls.boundary_morphic
#print axioms ZiminF36.L8Controls.boundary_explicit
#print axioms ZiminF36.L8Controls.below
#print axioms ZiminF36.L8Controls.above
#print axioms ZiminF36.L8Controls.witness_upper
#print axioms ZiminF36.L8Controls.threshold_sharp
#print axioms ZiminF36.L8Controls.not_unavoidable_125274
#print axioms ZiminF36.L8Controls.not_morphic_unavoidable_125274
#print axioms ZiminF36.L8Controls.unavoidable_125275
#print axioms ZiminF36.L8Controls.not_least_125276
#print axioms ZiminF36.L8Controls.not_least_125274
#print axioms ZiminF36.L8Controls.not_least_morphic_125276
#print axioms ZiminF36.L8Controls.not_least_morphic_125274
#print axioms ZiminF36.L8Controls.least_components
#print axioms ZiminF36.L8Controls.least_unique
#print axioms ZiminF36.L8Controls.least_unique_morphic
