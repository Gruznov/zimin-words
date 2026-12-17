import ZiminF37.L3.Final

/-!
# L4 · the potential over seven letters, losses of new runs and the payment of a return

UPPER.md §2 for `q = 7`, `d = 4`. A tail is the actual state of the scan, a list of runs
`v₁, …, v_k` (first run first). `Φ(∅) = 14`, `Φ = 16 − 2k − v_k` for `1 ≤ k ≤ 4` and
`Φ = 8 − Σ_{j=4}^{k} v_j` for `4 ≤ k ≤ 7`. Both branches are defined separately; `phi` uses the
lower one up to `k = 4` and `phi_branches_agree` proves that they coincide there.

All payments and losses have type `Int`; no truncated subtraction of `Nat` occurs. For a step of
the actual scan, `net s = t − Φ(old) + Φ(new)`. At a return this is the payment `pay a` of the
emitted charge (`pay_eq_net`); at a first or new run it is `−s`, where `s = Φ(old) − Φ(new) − t`
is the loss `slack s`.
-/

namespace ZiminF37.L4
open L3

/-- `v_k`, the length of the last run of a tail; `0` for the empty tail. -/
def lastSize (rs : List Run) : Int := ((rs.getLast?).map fun r => (r.size : Int)).getD 0

/-- Lower branch `16 − 2k − v_k`, used for `1 ≤ k ≤ 4`. -/
def phiLow (rs : List Run) : Int := 16 - 2 * (rs.length : Int) - lastSize rs

/-- Upper branch `8 − Σ_{j=4}^{k} v_j`, used for `4 ≤ k ≤ 7`. -/
def phiHigh (rs : List Run) : Int := 8 - ((rs.drop 3).map fun r => (r.size : Int)).sum

/-- The potential `Φ` of a tail. -/
def phi (rs : List Run) : Int :=
  if rs.length = 0 then 14 else if rs.length ≤ 4 then phiLow rs else phiHigh rs

/-- The two formulas agree at `k = 4`. -/
theorem phi_branches_agree (rs : List Run) (h : rs.length = 4) : phiLow rs = phiHigh rs := by
  match rs with
  | [_, _, _, _] => simp [phiLow, phiHigh, lastSize]
  | [] | [_] | [_, _] | [_, _, _] | _ :: _ :: _ :: _ :: _ :: _ => simp at h

/-- `phi` is the lower branch for `1 ≤ k ≤ 4` and the upper branch for `4 ≤ k`. -/
theorem phi_eq_low (rs : List Run) (h₁ : 1 ≤ rs.length) (h₂ : rs.length ≤ 4) :
    phi rs = phiLow rs := by
  simp [phi, show rs.length ≠ 0 by omega, h₂]

theorem phi_eq_high (rs : List Run) (h : 4 ≤ rs.length) : phi rs = phiHigh rs := by
  by_cases e : rs.length = 4
  · rw [phi_eq_low rs (by omega) (by omega), phi_branches_agree rs e]
  · simp [phi, show rs.length ≠ 0 by omega, show ¬ rs.length ≤ 4 by omega]

@[simp] theorem phi_nil : phi [] = 14 := by simp [phi]
@[simp] theorem phi_one (a : Run) : phi [a] = 14 - (a.size : Int) := by
  simp [phi, phiLow, lastSize]
@[simp] theorem phi_two (a b : Run) : phi [a, b] = 12 - (b.size : Int) := by
  simp [phi, phiLow, lastSize]
@[simp] theorem phi_three (a b c : Run) : phi [a, b, c] = 10 - (c.size : Int) := by
  simp [phi, phiLow, lastSize]
@[simp] theorem phi_four (a b c d : Run) : phi [a, b, c, d] = 8 - (d.size : Int) := by
  simp [phi, phiLow, lastSize]
@[simp] theorem phi_five (a b c d e : Run) :
    phi [a, b, c, d, e] = 8 - (d.size : Int) - e.size := by
  simp [phi, phiHigh]; omega
@[simp] theorem phi_six (a b c d e f : Run) :
    phi [a, b, c, d, e, f] = 8 - (d.size : Int) - e.size - f.size := by
  simp [phi, phiHigh]; omega

@[simp] theorem phi_seven (a b c d e f g : Run) :
    phi [a, b, c, d, e, f, g] = 8 - (d.size : Int) - e.size - f.size - g.size := by
  simp [phi, phiHigh]; omega

/-- The potential of a tail of at most seven runs of length at most two is nonnegative. -/
theorem phi_nonneg (rs : List Run) (hl : rs.length ≤ 7) (hs : ∀ r ∈ rs, r.size ≤ 2) :
    0 ≤ phi rs := by
  match rs with
  | [] => simp
  | [a] => have := hs a (by simp); simp; omega
  | [_, b] => have := hs b (by simp); simp; omega
  | [_, _, c] => have := hs c (by simp); simp; omega
  | [_, _, _, d] => have := hs d (by simp); simp; omega
  | [_, _, _, d, e] => have := hs d (by simp); have := hs e (by simp); simp; omega
  | [_, _, _, d, e, f] =>
    have := hs d (by simp); have := hs e (by simp); have := hs f (by simp); simp; omega
  | [_, _, _, d, e, f, g] =>
    have := hs d (by simp); have := hs e (by simp)
    have := hs f (by simp); have := hs g (by simp)
    simp; omega
  | _ :: _ :: _ :: _ :: _ :: _ :: _ :: _ :: _ => simp at hl

/-- The state after a step: the old tail extended by the new run, or, at a return, the runs
after the matched one followed by the new run. -/
def afterState (s : Step) : List Run :=
  match s.transition with
  | .ret _ mid => mid ++ [s.closing]
  | _ => s.before ++ [s.closing]

/-- `t − Φ(old) + Φ(new)` for a step of the scan. -/
def net (s : Step) : Int := (s.closing.size : Int) - phi s.before + phi (afterState s)

/-- The loss `s = Φ(old) − Φ(new) − t` at a first or new run; zero at a return. -/
def slack (s : Step) : Int :=
  match s.transition with
  | .ret .. => 0
  | _ => phi s.before - phi (afterState s) - (s.closing.size : Int)

/-- `t + Φ(new)` after a return of rank `1, …, 6`; it does not depend on the new run (`credit_eq`). -/
def credit : List Run → Int
  | [_] => 12
  | [_, _] => 10
  | [_, _, _] => 8
  | [_, _, _, d] => 8 - (d.size : Int)
  | [_, _, _, d, e] => 8 - (d.size : Int) - e.size
  | [_, _, _, d, e, f] => 8 - (d.size : Int) - e.size - f.size
  | _ => 0

/-- The payment of a return: `t − Φ(old) + Φ(new)`, see `pay_eq_net` and `pay_real`. -/
def pay (a : Charge) : Int := credit a.internal - phi a.before

theorem credit_eq (mid : List Run) (r : Run) (hl : 1 ≤ mid.length ∧ mid.length ≤ 6) :
    credit mid = (r.size : Int) + phi (mid ++ [r]) := by
  match mid with
  | [] | _ :: _ :: _ :: _ :: _ :: _ :: _ :: _ => simp at hl
  | [_] | [_, _] | [_, _, _] | [_, _, _, _] | [_, _, _, _, _] | [_, _, _, _, _, _] => simp [credit]

/-- The actual state after any step of the scan. -/
theorem state_after (rs : List Run) (s : Step) (hs : s ∈ steps rs) :
    afterState s = longest (rs.take (s.runId + 1)) := by
  obtain ⟨hit, hb, _, h⟩ := step_state hs
  obtain ⟨hi, he⟩ := List.getElem?_eq_some_iff.mp hit
  rw [List.take_succ_eq_append_getElem hi, he]
  cases hr : s.transition with
  | first =>
    rw [hr] at h
    simpa [afterState, hr, h.2.1] using h.2.2.symm
  | newLetter =>
    rw [hr] at h
    simpa [afterState, hr] using h.2.2.symm
  | ret old mid =>
    rw [hr] at h
    simpa [afterState, hr] using h.2.2.symm

/-- Every actual state of a piece scan has at most seven runs, each of length one or two, so the
formula for `Φ` applies and `0 ≤ Φ`. -/
theorem state_facts {w : List Letter} {J : Span} (hJ : J ∈ pieces w) (j : Nat) :
    let st := longest ((pieceRuns w J).take j)
    st.length ≤ 7 ∧ (∀ r ∈ st, 0 < r.size ∧ r.size ≤ 2) ∧ 0 ≤ phi st := by
  intro st
  have short (r : Run) (hr : r ∈ st) : 0 < r.size ∧ r.size ≤ 2 :=
    piece_run_short hJ (List.mem_of_mem_take ((longest_spec _).1.sublist.subset hr))
  exact ⟨longest_length_le_seven _, short,
    phi_nonneg _ (longest_length_le_seven _) fun r hr => (short r hr).2⟩

private theorem new_formula (before : List Run) (c : Run) (h₁ : before ≠ [])
    (h₇ : (before ++ [c]).length ≤ 7) :
    phi before - phi (before ++ [c]) - (c.size : Int) =
      if before.length ≤ 3 then 2 - lastSize before else 0 := by
  match before with
  | [] => exact absurd rfl h₁
  | [_] | [_, _] | [_, _, _] | [_, _, _, _] | [_, _, _, _, _] | [_, _, _, _, _, _] =>
    simp [lastSize] <;> omega
  | _ :: _ :: _ :: _ :: _ :: _ :: _ :: _ => simp at h₇

/-- The loss at the first run of a piece is zero. -/
theorem first_slack {rs : List Run} {s : Step} (hs : s ∈ steps rs) (h : s.transition = .first) :
    s.before = [] ∧ slack s = 0 := by
  obtain ⟨_, _, _, ht⟩ := step_state hs
  rw [h] at ht
  obtain ⟨_, hb, _⟩ := ht
  refine ⟨hb, ?_⟩
  simp [slack, afterState, h, hb]

/-- The loss when a new letter extends a tail of `k` runs: `2 − v_k` for `1 ≤ k ≤ 3` and zero
for `k = 4, 5, 6`. A full tail already contains every letter. -/
theorem new_slack {rs : List Run} {s : Step} (hs : s ∈ steps rs) (h : s.transition = .newLetter) :
    1 ≤ s.before.length ∧ s.before.length ≤ 6 ∧
    (s.before.length ≤ 3 → slack s = 2 - lastSize s.before) ∧
    (4 ≤ s.before.length → slack s = 0) := by
  obtain ⟨_, _, _, ht⟩ := step_state hs
  rw [h] at ht
  obtain ⟨hne, _, hlong⟩ := ht
  have len : (s.before ++ [s.closing]).length ≤ 7 := hlong ▸ longest_length_le_seven _
  have e := new_formula s.before s.closing hne len
  have pos := List.length_pos_iff.mpr hne
  simp only [List.length_append, List.length_singleton] at len
  have hsl : slack s = phi s.before - phi (s.before ++ [s.closing]) - (s.closing.size : Int) := by
    simp [slack, afterState, h]
  refine ⟨pos, by omega, fun hk => ?_, fun hk => ?_⟩
  · rw [hsl, e, if_pos hk]
  · rw [hsl, e, if_neg (by omega)]

theorem lastSize_le_two (rs : List Run) (h : ∀ r ∈ rs, r.size ≤ 2) : lastSize rs ≤ 2 := by
  induction rs with
  | nil => simp [lastSize]
  | cons x xs ih =>
    cases xs with
    | nil => have := h x (by simp); simp [lastSize]; omega
    | cons y ys =>
      have e : lastSize (x :: y :: ys) = lastSize (y :: ys) := by simp [lastSize]
      rw [e]
      exact ih (fun r hr => h r (List.mem_cons_of_mem x hr))

/-- Losses are nonnegative in any piece, since its runs have length one or two. -/
theorem slack_nonneg {w : List Letter} {J : Span} (hJ : J ∈ pieces w)
    {s : Step} (hs : s ∈ steps (pieceRuns w J)) : 0 ≤ slack s := by
  cases h : s.transition with
  | ret old mid => simp [slack, h]
  | first => rw [(first_slack hs h).2]
  | newLetter =>
    obtain ⟨l, u, low, high⟩ := new_slack hs h
    by_cases hk : s.before.length ≤ 3
    · rw [low hk]
      have hshort : ∀ r ∈ s.before, r.size ≤ 2 := fun r hr => by
        obtain ⟨_, hb, _, _⟩ := step_state hs
        rw [hb] at hr
        exact (piece_run_short hJ (List.mem_of_mem_take ((longest_spec _).1.sublist.subset hr))).2
      have := lastSize_le_two _ hshort
      omega
    · rw [high (by omega)]

/-- Local account of one step: a return contributes its payment, a new run minus its loss. -/
theorem local_account {w : List Letter} {J : Span} (hJ : J ∈ pieces w)
    {s : Step} (hs : s ∈ steps (pieceRuns w J)) (pid : Nat) (all : List Step) :
    net s = ((s.charge pid all).map pay).getD 0 - slack s := by
  cases h : s.transition with
  | first | newLetter => simp [net, slack, Step.charge, h]; omega
  | ret old mid =>
    obtain ⟨idx, hi, ej⟩ := List.mem_iff_getElem.mp hJ
    have ij : (pieces w)[idx]? = some J := List.getElem?_eq_some_iff.mpr ⟨hi, ej⟩
    obtain ⟨a, ha, _, _, _, hm, _⟩ := every_return_charged ij hs h
    obtain ⟨o⟩ := scan_origin ha
    have hl := o.rank_bounds
    rw [hm] at hl
    have e := credit_eq mid s.closing hl
    simp [net, slack, afterState, pay, Step.charge, h]; omega

end ZiminF37.L4
