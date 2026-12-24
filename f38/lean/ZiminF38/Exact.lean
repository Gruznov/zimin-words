import ZiminF38.L2.Final
import ZiminF38.L7.Final

/-!
# L8 · The exact Z₃ threshold over eight letters

The certified witness is existential. We keep it inside the proof and use its
prefixes for all smaller lengths. No spelling or choice of splicing order is needed.
-/
namespace ZiminF38

theorem lower_bound_morphic :
    ∃ w : List Letter, w.length = 27595656 ∧ ¬ ∃ v, MorphicInstance 3 v ∧ Factor v w := by
  obtain ⟨w, len, hw⟩ := lower_bound
  exact ⟨w, len, (free_iff_morphic (by decide : 1 ≤ 3)).mp hw⟩

/-- A single certified word supplies all lengths, including zero and the cap. -/
theorem free_prefix :
    ∃ w : List Letter, w.length = 27595656 ∧
      ∀ N : Nat, N ≤ 27595656 → (w.take N).length = N ∧ Free 3 (w.take N) := by
  obtain ⟨w, len, hw⟩ := lower_bound
  refine ⟨w, len, fun N hN => ⟨?_, hw.of_factor ?_⟩⟩
  · rw [List.length_take, len, Nat.min_eq_left hN]
  · exact ⟨[], w.drop N, (List.take_append_drop N w).symm⟩

theorem free_length_iff (N : Nat) :
    (∃ w : List Letter, w.length = N ∧ Free 3 w) ↔ N ≤ 27595656 := by
  constructor
  · rintro ⟨w, rfl, hw⟩
    exact upper_bound w hw
  · intro h
    obtain ⟨w, _, takeFree⟩ := free_prefix
    exact ⟨w.take N, takeFree N h⟩

theorem longest_free :
    IsGreatest {N : Nat | ∃ w : List Letter, w.length = N ∧ Free 3 w} 27595656 :=
  ⟨lower_bound, fun N h => (free_length_iff N).mp h⟩

/-- Exact-length quantification on the entire natural line. -/
theorem unavoidableAt_iff (N : Nat) : UnavoidableAt N ↔ 27595657 ≤ N := by
  constructor
  · intro h
    by_contra short
    obtain ⟨w, len, hw⟩ := (free_length_iff N).mpr (by omega)
    exact hw (h w len)
  · intro long w len
    by_contra hw
    have := upper_bound w hw
    omega

theorem morphicUnavoidableAt_iff (N : Nat) : MorphicUnavoidableAt N ↔ 27595657 ≤ N :=
  (unavoidableAt_iff_morphic N).symm.trans (unavoidableAt_iff N)

/-- Contiguous ABACABA with three nonempty images, which may coincide. -/
def ExplicitAt (N : Nat) : Prop :=
  ∀ w : List Letter, w.length = N → ∃ A B C : List Letter,
    A ≠ [] ∧ B ≠ [] ∧ C ≠ [] ∧ Factor (A ++ B ++ A ++ C ++ A ++ B ++ A) w

theorem explicitAt_iff (N : Nat) : ExplicitAt N ↔ 27595657 ≤ N := by
  simpa only [UnavoidableAt, ExplicitAt, contains_iff_explicit] using unavoidableAt_iff N

theorem f_3_8 : IsLeast {N : Nat | UnavoidableAt N} 27595657 :=
  ⟨(unavoidableAt_iff _).mpr le_rfl, fun N h => (unavoidableAt_iff N).mp h⟩

theorem f_3_8_morphic : IsLeast {N : Nat | MorphicUnavoidableAt N} 27595657 :=
  ⟨(morphicUnavoidableAt_iff _).mpr le_rfl, fun N h => (morphicUnavoidableAt_iff N).mp h⟩

theorem f_3_8_explicit : IsLeast {N : Nat | ExplicitAt N} 27595657 :=
  ⟨(explicitAt_iff _).mpr le_rfl, fun N h => (explicitAt_iff N).mp h⟩

end ZiminF38
