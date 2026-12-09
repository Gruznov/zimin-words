import ZiminF33.Overlap
import ZiminF33.Automaton.Step

/-!
# Every window opens at most once (Lemma 3.3 and Theorem 3.4)

`u` is the word read so far, `m` a catalogue word, `L = |m|`, `s` its leftmost occurrence in `u`.
The state after `u` is described by `WindowInvariant`. While the window is open its age `a` satisfies
`a + s + 1 = |u|`; it expires when `|u| = s + 2L`. A repeat starting at `s + L` ends at that very step,
when the window is still present, so it does not open anything. Cubes are removed only by expiry, a
non-cube also by its second occurrence.
-/

namespace ZiminF33

section Occurrences

variable {α : Type*}

theorem OccursAt.append {v u : List α} {p : ℕ} (h : OccursAt v u p) (t : List α) :
    OccursAt v (u ++ t) p := by
  obtain ⟨a, b, rfl, rfl⟩ := h
  exact ⟨a, b ++ t, by simp [List.append_assoc], rfl⟩

/-- A suffix is an occurrence that ends at the end of the word. -/
theorem suffix_iff_occursAt {v w : List α} :
    v <:+ w ↔ ∃ p, OccursAt v w p ∧ p + v.length = w.length := by
  constructor
  · rintro ⟨a, rfl⟩
    exact ⟨a.length, ⟨a, [], by simp, rfl⟩, by simp⟩
  · rintro ⟨p, ⟨a, b, rfl, rfl⟩, h⟩
    have : b = [] := List.length_eq_zero_iff.mp (by simp only [List.length_append] at h; omega)
    exact ⟨a, by simp [this]⟩

/-- The occurrences after reading one more letter: the old ones and possibly one that ends now. -/
theorem occursAt_concat_iff {v u : List α} {x : α} {p : ℕ} :
    OccursAt v (u ++ [x]) p ↔
      OccursAt v u p ∨ (v <:+ u ++ [x] ∧ p + v.length = u.length + 1) := by
  constructor
  · rintro ⟨a, b, h, rfl⟩
    rcases List.eq_nil_or_concat b with rfl | ⟨b, y, rfl⟩
    · refine .inr ⟨⟨a, by simpa using h.symm⟩, ?_⟩
      simpa using (congrArg List.length h).symm
    · refine .inl ⟨a, b, ?_, rfl⟩
      rw [List.concat_eq_append, ← List.append_assoc] at h
      exact (List.append_inj' h rfl).1
  · rintro (h | ⟨h, hp⟩)
    · exact h.append _
    · obtain ⟨q, hq, hl⟩ := suffix_iff_occursAt.mp h
      rw [List.length_append, List.length_singleton] at hl
      rwa [show p = q by omega]

end Occurrences

variable {α : Type*} [DecidableEq α] {M : Catalogue α}

/-! ### The remembered suffix -/

/-- The state remembers the last `min (|u|, 5)` letters. -/
theorem run_suffix (M : Catalogue α) (u : List α) : (run M u).suffix = u.drop (u.length - 5) := by
  induction u using List.reverseRecOn with
  | nil => rfl
  | append_singleton u x ih =>
    rw [run_concat]
    simp only [step, ih]
    rw [← List.drop_append_of_le_length (by omega), List.drop_drop]
    congr 1
    simp only [List.length_drop, List.length_append, List.length_singleton]
    omega

/-- For words of length at most 6 the test on the remembered letters is the test on the whole word. -/
theorem suffix_test_iff {m : List α} (hm : m.length ≤ 6) (u : List α) (x : α) :
    m <:+ (run M u).suffix ++ [x] ↔ m <:+ u ++ [x] := by
  have hs : (run M u).suffix ++ [x] <:+ u ++ [x] := by
    rw [run_suffix, ← List.drop_append_of_le_length (by omega)]
    exact List.drop_suffix _ _
  refine ⟨fun h => h.trans hs, fun h => ?_⟩
  by_cases hu : u.length ≤ 5
  · rwa [run_suffix, show u.length - 5 = 0 by omega, List.drop_zero]
  · refine List.suffix_of_suffix_length_le h hs ?_
    rw [run_suffix, List.length_append, List.length_drop, List.length_singleton]
    omega

/-- Lemma 3.3(a): the test succeeds at a step iff an occurrence ends there. -/
theorem ends_iff (hM : M.SatisfiesA1) (u : List α) (x : α) (i : Fin M.size) :
    M.word i <:+ (run M u).suffix ++ [x] ↔
      ∃ p, OccursAt (M.word i) (u ++ [x]) p ∧ p + (M.word i).length = u.length + 1 := by
  rw [suffix_test_iff (hM i).2, suffix_iff_occursAt]
  simp

/-! ### The invariant -/

/-- What the automaton knows about the `i`-th word after reading `u`. -/
inductive WindowInvariant (M : Catalogue α) (u : List α) (i : Fin M.size) : Prop
  /-- no occurrence so far -/
  | unseen (no : ∀ p, ¬ OccursAt (M.word i) u p) (window : (run M u).window i = none)
      (count : openingCount M u i = 0)
  /-- the window opened by the leftmost occurrence `s` is present -/
  | present (s age : ℕ) (occ : OccursAt (M.word i) u s) (left : ∀ q, OccursAt (M.word i) u q → s ≤ q)
      (window : (run M u).window i = some age) (count : openingCount M u i = 1)
      (age_eq : age + s + 1 = u.length) (lt : u.length < s + 2 * (M.word i).length)
  /-- it has expired -/
  | expired (s : ℕ) (occ : OccursAt (M.word i) u s) (left : ∀ q, OccursAt (M.word i) u q → s ≤ q)
      (window : (run M u).window i = none) (count : openingCount M u i = 1)
      (le : s + 2 * (M.word i).length ≤ u.length)
  /-- a non-cube window was closed by the second occurrence `q` -/
  | closed (s q : ℕ) (occ : OccursAt (M.word i) u s) (left : ∀ q, OccursAt (M.word i) u q → s ≤ q)
      (window : (run M u).window i = none) (count : openingCount M u i = 1)
      (nonCube : IsNonCubeForm (M.word i)) (occ' : OccursAt (M.word i) u q) (lt : s < q)

/-- Lemma 3.3(b) and the proof of Theorem 3.4. -/
theorem windowInvariant (hM : M.SatisfiesA1) (i : Fin M.size) (u : List α) (hu : Free 3 u) :
    WindowInvariant M u i := by
  have h2 := (hM i).instance_two
  have hL := (hM i).three_le_length
  induction u using List.reverseRecOn with
  | nil =>
    refine .unseen (fun p h => ?_) rfl rfl
    have := h.fits
    simp only [List.length_nil] at this
    omega
  | append_singleton u x ih =>
    have htest := suffix_test_iff (M := M) (hM i).2 u x
    have hlen : (u ++ [x]).length = u.length + 1 := by simp
    -- the leftmost occurrence stays leftmost
    have left' : ∀ {s}, OccursAt (M.word i) u s → (∀ q, OccursAt (M.word i) u q → s ≤ q) →
        ∀ q, OccursAt (M.word i) (u ++ [x]) q → s ≤ q := fun {s} hs left q hq => by
      rcases occursAt_concat_iff.mp hq with h | ⟨-, h⟩
      · exact left q h
      · have := hs.fits; omega
    -- nothing is opened: the counter keeps its value
    have keep : i ∉ (step M (run M u) x).2 → openingCount M (u ++ [x]) i = openingCount M u i :=
      fun h => by rw [openingCount_concat, if_neg h, Nat.add_zero]
    by_cases ends : M.word i <:+ u ++ [x]
    · -- an occurrence `n` ends at this step
      obtain ⟨n, hn, hnl⟩ := suffix_iff_occursAt.mp ends
      rw [hlen] at hnl
      cases ih (hu.of_factor ⟨[], [x], by simp⟩) with
      | unseen no window count =>
        obtain ⟨ho, hw⟩ := window_opened window (htest.mpr ends)
        refine .present n _ hn (fun q hq => ?_) ((congrArg (·.window i) (run_concat M u x)).trans hw)
          ?_ ?_ ?_
        · rcases occursAt_concat_iff.mp hq with h | ⟨-, h⟩
          · exact (no q h).elim
          · omega
        · rw [openingCount_concat, if_pos ho, count]
        · omega
        · omega
      | present s age occ left window count age_eq lt =>
        have count' := (keep (not_opened_of_present window)).trans count
        have hsn : s < n := by have := occ.fits; omega
        by_cases hc : IsCube (M.word i)
        · -- a repeated cube only ages
          have hw := window_aged (x := x) window (.inl hc)
          rw [← run_concat] at hw
          split_ifs at hw with h
          · exact .present s _ (occ.append _) (left' occ left) hw count' (by omega) (by omega)
          · exact .expired s (occ.append _) (left' occ left) hw count' (by omega)
        · -- a repeated non-cube is closed, also at the last step before expiry
          have hw := window_closed window hc (htest.mpr ends)
          rw [← run_concat] at hw
          exact .closed s n (occ.append _) (left' occ left) hw count' ((hM i).1.resolve_left hc) hn hsn
      | expired s occ left window count le =>
        -- the new occurrence would start after `s + L`
        have := window_bound (by omega) hu h2 (occ.append _) hn
        omega
      | closed s q occ left window count nonCube occ' lt =>
        -- the new occurrence would be the third one
        exact (nonCube_not_three nonCube hu h2 (occ.append _) (occ'.append _) hn lt
          (by have := occ'.fits; omega)).elim
    · -- no occurrence ends at this step
      have hno : ¬ M.word i <:+ (run M u).suffix ++ [x] := mt htest.mp ends
      cases ih (hu.of_factor ⟨[], [x], by simp⟩) with
      | unseen no window count =>
        obtain ⟨ho, hw⟩ := window_absent window hno
        rw [← run_concat] at hw
        refine .unseen (fun p hp => ?_) hw ((keep ho).trans count)
        rcases occursAt_concat_iff.mp hp with h | ⟨h, -⟩
        · exact no p h
        · exact ends h
      | present s age occ left window count age_eq lt =>
        have count' := (keep (not_opened_of_present window)).trans count
        have hw := window_aged (x := x) window (.inr hno)
        rw [← run_concat] at hw
        split_ifs at hw with h
        · exact .present s _ (occ.append _) (left' occ left) hw count' (by omega) (by omega)
        · exact .expired s (occ.append _) (left' occ left) hw count' (by omega)
      | expired s occ left window count le =>
        obtain ⟨ho, hw⟩ := window_absent window hno
        rw [← run_concat] at hw
        exact .expired s (occ.append _) (left' occ left) hw ((keep ho).trans count) (by omega)
      | closed s q occ left window count nonCube occ' lt =>
        obtain ⟨ho, hw⟩ := window_absent window hno
        rw [← run_concat] at hw
        exact .closed s q (occ.append _) (left' occ left) hw ((keep ho).trans count) nonCube
          (occ'.append _) lt

/-! ### Theorem 3.4 -/

/-- In a `Z₃`-free word a catalogue word that occurs is opened exactly once. -/
theorem openingCount_eq_one (hM : M.SatisfiesA1) {w : List α} (hw : Free 3 w) {i : Fin M.size}
    (h : Factor (M.word i) w) : openingCount M w i = 1 := by
  obtain ⟨p, hp⟩ := factor_iff_occursAt.mp h
  cases windowInvariant hM i w hw with
  | unseen no => exact (no p hp).elim
  | present _ _ _ _ _ count => exact count
  | expired _ _ _ _ count => exact count
  | closed _ _ _ _ _ count => exact count

/-- A catalogue word that does not occur is never opened. -/
theorem openingCount_eq_zero (hM : M.SatisfiesA1) {w : List α} (hw : Free 3 w) {i : Fin M.size}
    (h : ¬ Factor (M.word i) w) : openingCount M w i = 0 := by
  cases windowInvariant hM i w hw with
  | unseen _ _ count => exact count
  | present _ _ occ => exact (h occ.factor).elim
  | expired _ occ => exact (h occ.factor).elim
  | closed _ _ occ => exact (h occ.factor).elim

/-- **Theorem 3.4.** In an arbitrary `Z₃`-free word every window opens at most once. -/
theorem one_opening (hM : M.SatisfiesA1) {w : List α} (hw : Free 3 w) (i : Fin M.size) :
    openingCount M w i ≤ 1 := by
  by_cases h : Factor (M.word i) w
  · exact (openingCount_eq_one hM hw h).le
  · exact (openingCount_eq_zero hM hw h).le.trans (Nat.zero_le 1)

end ZiminF33
