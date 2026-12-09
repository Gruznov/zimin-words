import ZiminF33.Automaton.Data

/-!
# The window automaton (Definition 3.2)

The rule for a catalogue word is chosen by the presence of its window *before* the step. If the
window is present, an occurrence ending now is a repeat, also at the step where the window expires.
The automaton is total and rejects nothing.

Step `T ≥ 1` reads the letter with index `T - 1`; the state after `T` letters is `run M (w.take T)`.
-/

namespace ZiminF33

/-- The new window of one catalogue word of length `L`. `cube`: the word is a cube; `occ`: it ends
at this step. -/
def windowStep (cube occ : Bool) (L : ℕ) : Option ℕ → Option ℕ
  | some age =>
    if occ && !cube then none
    else if age + 1 ≤ 2 * L - 2 then some (age + 1) else none
  | none => if occ then some (L - 1) else none

variable {α : Type*} [DecidableEq α] (M : Catalogue α)

/-- The source: empty suffix, no windows. -/
def initialState : State M := ⟨[], fun _ => none⟩

/-- The successor state and the set of words opened at this step. -/
def step (s : State M) (x : α) : State M × Finset (Fin M.size) :=
  let t := s.suffix ++ [x]
  (⟨t.drop (t.length - 5),
    fun i => windowStep (isCube (M.word i)) ((M.word i).isSuffixOf t) (M.word i).length
      (s.window i)⟩,
   Finset.univ.filter fun i => s.window i = none ∧ (M.word i).isSuffixOf t = true)

/-- The state reached from `s` by reading a word. -/
def runFrom : State M → List α → State M
  | s, [] => s
  | s, x :: w => runFrom (step M s x).1 w

/-- The sets opened at the successive steps from `s`. -/
def openingsFrom : State M → List α → List (Finset (Fin M.size))
  | _, [] => []
  | s, x :: w => (step M s x).2 :: openingsFrom (step M s x).1 w

def run (w : List α) : State M := runFrom M (initialState M) w

/-- The set opened at step `T` is entry `T - 1`. -/
def openings (w : List α) : List (Finset (Fin M.size)) := openingsFrom M (initialState M) w

/-- The number of steps that open the `i`-th word. -/
def openingCount (w : List α) (i : Fin M.size) : ℕ := (openings M w).countP (i ∈ ·)

/-- Conditions (A2)–(A4) of the certificate C-A. This is a definition only; M1 proves nothing about
the actual data. -/
structure CertificateData.Valid {M : Catalogue α} (C : CertificateData M) : Prop where
  source_mem : initialState M ∈ C.states
  closed : ∀ s ∈ C.states, ∀ x, (step M s x).1 ∈ C.states
  potential_nonneg : ∀ s ∈ C.states, 0 ≤ C.potential s
  weight_nonneg : ∀ i, 0 ≤ C.weight i
  local_ineq : ∀ s ∈ C.states, ∀ x,
    1 ≤ C.potential s - C.potential (step M s x).1 + ∑ i ∈ (step M s x).2, C.weight i

/-! ### The three rules -/

section Rules

variable {M} {s : State M} {x : α} {i : Fin M.size}

theorem mem_opened_iff :
    i ∈ (step M s x).2 ↔ s.window i = none ∧ M.word i <:+ s.suffix ++ [x] := by
  simp [step]

/-- Rule 1 never opens a window, whatever happens to the present one. -/
theorem not_opened_of_present {age : ℕ} (h : s.window i = some age) : i ∉ (step M s x).2 := by
  simp [mem_opened_iff, h]

/-- Rule 1, non-cube: a repeat closes the window. -/
theorem window_closed {age : ℕ} (h : s.window i = some age) (hc : ¬ IsCube (M.word i))
    (ho : M.word i <:+ s.suffix ++ [x]) : (step M s x).1.window i = none := by
  have hc' : isCube (M.word i) = false := Bool.eq_false_iff.mpr (mt isCube_iff.mp hc)
  simp [step, windowStep, h, hc', ho]

/-- Rule 1 otherwise: a cube, or no occurrence. The window ages and is kept up to age `2|m| - 2`
inclusive. -/
theorem window_aged {age : ℕ} (h : s.window i = some age)
    (hk : IsCube (M.word i) ∨ ¬ M.word i <:+ s.suffix ++ [x]) :
    (step M s x).1.window i =
      if age + 1 ≤ 2 * (M.word i).length - 2 then some (age + 1) else none := by
  rcases hk with hc | ho
  · simp [step, windowStep, h, isCube_iff.mpr hc]
  · simp [step, windowStep, h, ho]

/-- Rule 2. -/
theorem window_opened (h : s.window i = none) (ho : M.word i <:+ s.suffix ++ [x]) :
    i ∈ (step M s x).2 ∧ (step M s x).1.window i = some ((M.word i).length - 1) :=
  ⟨mem_opened_iff.mpr ⟨h, ho⟩, by simp [step, windowStep, h, ho]⟩

/-- Rule 3. -/
theorem window_absent (h : s.window i = none) (ho : ¬ M.word i <:+ s.suffix ++ [x]) :
    i ∉ (step M s x).2 ∧ (step M s x).1.window i = none :=
  ⟨fun hi => ho (mem_opened_iff.mp hi).2, by simp [step, windowStep, h, ho]⟩

end Rules

/-! ### Runs -/

theorem runFrom_append (s : State M) (u v : List α) :
    runFrom M s (u ++ v) = runFrom M (runFrom M s u) v := by
  induction u generalizing s with
  | nil => rfl
  | cons x u ih => exact ih _

theorem openingsFrom_append (s : State M) (u v : List α) :
    openingsFrom M s (u ++ v) = openingsFrom M s u ++ openingsFrom M (runFrom M s u) v := by
  induction u generalizing s with
  | nil => rfl
  | cons x u ih => simp [openingsFrom, runFrom, ih]

theorem run_concat (w : List α) (x : α) : run M (w ++ [x]) = (step M (run M w) x).1 :=
  runFrom_append M _ w [x]

theorem openings_concat (w : List α) (x : α) :
    openings M (w ++ [x]) = openings M w ++ [(step M (run M w) x).2] :=
  openingsFrom_append M _ w [x]

theorem openingCount_concat (w : List α) (x : α) (i : Fin M.size) :
    openingCount M (w ++ [x]) i =
      openingCount M w i + if i ∈ (step M (run M w) x).2 then 1 else 0 := by
  simp [openingCount, openings_concat, List.countP_cons]

/-! ### Ages as natural numbers -/

/-- Rules 1–3 literally as in Definition 3.2, with integer ages. -/
def windowStepInt (cube occ : Bool) (L : ℕ) : Option ℤ → Option ℤ
  | some age =>
    if occ && !cube then none
    else if age + 1 ≤ 2 * (L : ℤ) - 2 then some (age + 1) else none
  | none => if occ then some ((L : ℤ) - 1) else none

/-- For words of positive length the natural and the integer rule agree; in particular truncated
subtraction is harmless. -/
theorem windowStep_cast (cube occ : Bool) {L : ℕ} (hL : 1 ≤ L) (W : Option ℕ) :
    (windowStep cube occ L W).map (Nat.cast : ℕ → ℤ) =
      windowStepInt cube occ L (W.map Nat.cast) := by
  cases W with
  | none => cases occ <;> simp [windowStep, windowStepInt, hL]
  | some age =>
    have : age + 1 ≤ 2 * L - 2 ↔ (age : ℤ) + 1 ≤ 2 * (L : ℤ) - 2 := by omega
    simp only [windowStep, windowStepInt, Option.map_some', this]
    split_ifs <;> simp

/-- On reachable states an open window has age between `|m| - 1` and `2|m| - 2`. -/
theorem age_bounds {M : Catalogue α} (hM : M.SatisfiesA1) (w : List α) {i : Fin M.size} {age : ℕ}
    (h : (run M w).window i = some age) :
    (M.word i).length ≤ age + 1 ∧ age + 2 ≤ 2 * (M.word i).length := by
  have hL := (hM i).three_le_length
  induction w using List.reverseRecOn generalizing age with
  | nil => cases h
  | append_singleton w x ih =>
    rw [run_concat] at h
    cases hW : (run M w).window i with
    | none =>
      by_cases ho : M.word i <:+ (run M w).suffix ++ [x]
      · rw [(window_opened hW ho).2, Option.some.injEq] at h; omega
      · rw [(window_absent hW ho).2] at h; cases h
    | some a =>
      have := ih hW
      by_cases hk : IsCube (M.word i) ∨ ¬ M.word i <:+ (run M w).suffix ++ [x]
      · rw [window_aged hW hk] at h
        split_ifs at h
        rw [Option.some.injEq] at h; omega
      · push_neg at hk
        rw [window_closed hW hk.1 hk.2] at h; cases h

end ZiminF33
