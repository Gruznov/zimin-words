import ZiminF38.Semantics
import Local

/-!
A pair of equal inclusion-minimal returns witnesses a Z₃ instance precisely
when there is a nonempty gap. This criterion applies to arbitrary words,
including the constant triples produced by the special end runs.
-/
namespace ZiminF38

open Pilot.Local

/-- Two occurrences may overlap or touch. The positions count letters. -/
def Separated (w : List Letter) : Prop :=
  ∀ (v : List Letter) (i j : Nat), Minimal v →
    OccursAt v w i → OccursAt v w j → j ≤ i + v.length

theorem minimal_factor_of_return {u : List Letter} (hu : Return u) :
    ∃ v, Minimal v ∧ Factor v u := by
  by_cases hm : Minimal u
  · exact ⟨u, hm, [], [], by simp⟩
  have h : ¬ ∀ a v c, u = a ++ v ++ c → Return v → a = [] ∧ c = [] :=
    fun he => hm ⟨hu, he⟩
  push_neg at h
  obtain ⟨a, v, c, rfl, hv, hne⟩ := h
  have hl : v.length < (a ++ v ++ c).length := by
    by_cases ha : a = []
    · have hc := List.length_pos_iff.mpr (hne ha)
      simp only [List.length_append]
      omega
    · have ha' := List.length_pos_iff.mpr ha
      simp only [List.length_append]
      omega
  obtain ⟨v', hm', hf⟩ := minimal_factor_of_return hv
  exact ⟨v', hm', hf.trans ⟨a, c, rfl⟩⟩
termination_by u.length

/-- For ABA use the first letter of each A, then shrink to a minimal return. -/
theorem minimal_factor_of_two {u : List Letter} (hu : Instance 2 u) :
    ∃ v, Minimal v ∧ Factor v u := by
  obtain ⟨A, B, hA, hB, rfl⟩ := instance_two_iff.mp hu
  cases A with
  | nil => contradiction
  | cons x a =>
    have hr : Return (x :: ((a ++ B) ++ [x])) := ⟨x, a ++ B, by simp [hB], rfl⟩
    obtain ⟨v, hm, hf⟩ := minimal_factor_of_return hr
    exact ⟨v, hm, hf.trans ⟨[], a, by simp⟩⟩

/-- Both copies of ABA contain the same minimal return at the same offset. -/
theorem free_of_separated {w : List Letter} (h : Separated w) : Free 3 w := by
  rintro ⟨u, hu, p, q, rfl⟩
  obtain ⟨v, c, hv, hc, rfl⟩ := (instance_succ_iff (n := 2) (by decide)).mp hu
  obtain ⟨m, hm, a, b, rfl⟩ := minimal_factor_of_two hv
  have hle := h m (p ++ a).length (p ++ (a ++ m ++ b) ++ c ++ a).length hm
    ⟨p ++ a, b ++ c ++ (a ++ m ++ b) ++ q, by simp, rfl⟩
    ⟨p ++ (a ++ m ++ b) ++ c ++ a, b ++ q, by simp, rfl⟩
  have hc' := List.length_pos_iff.mpr hc
  simp only [List.length_append] at hle
  omega

theorem separated_of_free {w : List Letter} (h : Free 3 w) : Separated w := by
  rintro v i j hm ⟨a, b, ha, rfl⟩ ⟨c, d, hc, rfl⟩
  by_contra! hgap
  have htwo : Instance 2 v := by
    obtain ⟨x, t, ht, rfl⟩ := hm.1
    exact instance_two_iff.mpr ⟨[x], t, by simp, ht, rfl⟩
  have he : (a ++ v) ++ b = c ++ (v ++ d) := by
    rw [← List.append_assoc c, ← hc, ← ha]
  rcases List.append_eq_append_iff.mp he with ⟨z, he', _⟩ | ⟨z, he', _⟩
  · have hn : z ≠ [] := by
      intro hz
      simp [hz] at he'
      rw [he', List.length_append] at hgap
      omega
    apply h
    exact ⟨v ++ z ++ v, (instance_succ_iff (n := 2) (by decide)).mpr
      ⟨v, z, htwo, hn, rfl⟩, a, d, by rw [hc, he']; simp⟩
  · have hl := congrArg List.length he'
    simp only [List.length_append] at hl
    omega

theorem free_iff_separated (w : List Letter) : Free 3 w ↔ Separated w :=
  ⟨separated_of_free, free_of_separated⟩

/-- The constant case left out of the ordinary scanner is exactly xxx. -/
theorem minimal_cases {v : List Letter} (h : Minimal v) :
    Literal v ∨ ∃ x, v = [x, x, x] := by
  obtain ⟨x, b, hb, rfl⟩ := h.1
  by_cases e : b = [x]
  · exact .inr ⟨x, by simp [e]⟩
  obtain ⟨hx, hg⟩ := (minimal_iff hb e).mp h
  exact .inl (literal_iff.mpr ⟨x, b, hb, hx, hg, rfl⟩)

theorem triple_minimal (x : Letter) : Minimal [x, x, x] := by
  refine ⟨⟨x, [x], by simp, rfl⟩, ?_⟩
  rintro a _ c e ⟨y, t, ht, rfl⟩
  have hl := congrArg List.length e
  have hn := List.length_pos_iff.mpr ht
  simp only [List.length_append, List.length_cons, List.length_nil] at hl
  exact ⟨List.eq_nil_of_length_eq_zero (by omega), List.eq_nil_of_length_eq_zero (by omega)⟩

private theorem triple_cons {x y : Letter} {w : List Letter} (h : Factor [x,x,x] (y :: w)) :
    (y = x ∧ ∃ t, w = x :: x :: t) ∨ Factor [x,x,x] w := by
  obtain ⟨a, b, ha⟩ := h
  cases a with
  | nil =>
    simp at ha
    exact .inl ⟨ha.1, b, ha.2⟩
  | cons z a =>
    simp only [List.cons_append, List.cons.injEq] at ha
    exact .inr ⟨a, b, ha.2⟩

theorem ordinary_no_triple {s : List Run} (h : Ordinary s) (x : Letter) :
    ¬ Factor [x,x,x] (emit s) := by
  induction s with
  | nil => simp [Factor]
  | cons r s ih =>
    obtain ⟨y,b⟩ := r
    have hn : ∀ t, emit s ≠ y :: t := by
      intro t e
      cases s with
      | nil => simp at e
      | cons q u =>
        obtain ⟨z,c⟩ := q
        simp only [emit_cons, List.cons.injEq] at e
        exact h [] y b c u (by simp [e.1])
    have ht := ih (Ordinary.suffix (p := [(y,b)]) h)
    have h1 : ¬ Factor [x,x,x] (y :: emit s) := by
      intro hf
      rcases triple_cons hf with ⟨rfl, t, e⟩ | hh
      · exact hn _ e
      · exact ht hh
    cases b with
    | false => simpa [extra] using h1
    | true =>
      simp only [emit_cons, extra, if_true, List.cons_append, List.nil_append]
      intro hf
      rcases triple_cons hf with ⟨rfl, t, e⟩ | hh
      · exact hn _ (List.cons.inj e).2
      · exact h1 hh

/-- On ordinary inputs a mark appears exactly at the starts of minimal returns
whose rightmost letter lies in the extension. Its start may precede the seam. -/
theorem scan_occurs_iff (s t : List Run) (ho : Ordinary (s ++ t)) (v : List Letter) (i : Nat) :
    (∃ k, (k,i) ∈ scan s t ∧ spell k = v) ↔
    Minimal v ∧ OccursAt v (emit (s ++ t)) i ∧ width s < i + v.length := by
  rw [scan_iff s t ho]
  constructor
  · rintro ⟨hl, a, c, he, rfl, hc⟩
    have he' : width (s ++ t) = (a ++ v ++ c).length := congrArg List.length he
    rw [width_append, List.length_append, List.length_append] at he'
    exact ⟨hl.1, ⟨a, c, he, rfl⟩, by omega⟩
  · rintro ⟨hm, ⟨a, c, he, rfl⟩, hpos⟩
    have he' : width (s ++ t) = (a ++ v ++ c).length := congrArg List.length he
    rw [width_append, List.length_append, List.length_append] at he'
    rcases minimal_cases hm with hl | ⟨x, rfl⟩
    · exact ⟨hl, a, c, he, rfl, by omega⟩
    · exact (ordinary_no_triple ho x ⟨a, c, he⟩).elim

/-- No return is internal to the initial window of distinct names. -/
theorem window_scan_iff (s t : List Run) (ho : Ordinary (s ++ t)) (hw : Window s)
    (v : List Letter) (i : Nat) :
    (∃ k, (k,i) ∈ scan s t ∧ spell k = v) ↔
    Minimal v ∧ OccursAt v (emit (s ++ t)) i := by
  rw [scan_occurs_iff s t ho]
  constructor
  · exact fun h => ⟨h.1, h.2.1⟩
  · rintro ⟨hm, he⟩
    refine ⟨hm, he, ?_⟩
    obtain ⟨a, c, e, rfl⟩ := he
    by_contra! hbad
    have he' : width (s ++ t) = (a ++ v ++ c).length := congrArg List.length e
    rw [width_append, List.length_append, List.length_append] at he'
    rw [emit_append] at e
    obtain ⟨d, _, ed⟩ := cut e (show (emit t).length ≤ c.length from
      (show width t ≤ c.length by omega))
    obtain ⟨x, B, hB, rfl⟩ := hm.1
    exact (gap_iff ho.init).mpr hw.2 ⟨a, x, B, d, hB, by simpa using ed⟩

theorem free_of_scan {s t : List Run} (ho : Ordinary (s ++ t)) (hw : Window s)
    (h : ∀ k i j, (k, i) ∈ scan s t → (k, j) ∈ scan s t → j ≤ i + (spell k).length) :
    Free 3 (emit (s ++ t)) := by
  apply free_of_separated
  intro v i j hm hi hj
  obtain ⟨k, hk, rfl⟩ := (window_scan_iff _ _ ho hw v i).mpr ⟨hm, hi⟩
  obtain ⟨l, hl, he⟩ := (window_scan_iff _ _ ho hw _ j).mpr ⟨hm, hj⟩
  obtain ⟨_, _, _, hnk⟩ := scan_valid hk
  obtain ⟨_, _, _, hnl⟩ := scan_valid hl
  have hkl := spell_injective hnl hnk he
  rw [hkl] at hl
  exact h k i j hk hl

end ZiminF38
