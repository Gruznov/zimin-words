import ZiminF38.L4.Profiles

/-!
# L4 · payments on the actual scan

The L3 charge records the closing index but not the closing width. At
small ranks the width matters. Read it in the original piece, using both
indices of the charge. The zero fallback is excluded on every actual return.
-/
namespace ZiminF38.L4
open L3

def sizes (rs : List Run) : List Nat := rs.map fun r => r.size

@[simp] theorem sizes_append (rs us : List Run) :
    sizes (rs ++ us) = sizes rs ++ sizes us := by simp [sizes]

@[simp] theorem sizes_length (rs : List Run) : (sizes rs).length = rs.length :=
  by simp [sizes]

theorem sizes_short {rs : List Run} (hs : ∀ r ∈ rs, 0 < r.size ∧ r.size ≤ 2) :
    ∀ x ∈ sizes rs, 1 ≤ x ∧ x ≤ 2 := by
  intro x hx
  obtain ⟨r, hr, rfl⟩ := List.mem_map.mp hx
  exact hs r hr

def potential (rs : List Run) : Int := D3 (sizes rs)

@[simp] theorem potential_nil : potential [] = 0 := D3_nil

def afterState (s : Step) : List Run :=
  match s.transition with
  | .ret _ mid => mid ++ [s.closing]
  | _ => s.before ++ [s.closing]

def net (s : Step) : Int :=
  3 * (s.closing.size : Int) + potential s.before - potential (afterState s)

def slack (s : Step) : Int :=
  match s.transition with
  | .ret .. => 0
  | _ => -net s

def closingSize (w : List Letter) (pid j : Nat) : Nat :=
  match (pieces w)[pid]? with
  | none => 0
  | some J => ((pieceRuns w J)[j]?.map fun r => r.size).getD 0

def pay (w : List Letter) (a : Charge) : Int :=
  cost3 (sizes a.before) (sizes a.internal) (closingSize w a.pieceId a.runId)

def allowance (a : Charge) : Int :=
  if a.runId = a.chain.first then beta3 (sizes a.internal) else alpha3 (sizes a.internal)

/-- Adapted from the F37 telescope. The successor state is the actual longest suffix. -/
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

theorem closing_at {w : List Letter} {pid j : Nat} {J : Span} {r : Run}
    (hj : (pieces w)[pid]? = some J) (hr : (pieceRuns w J)[j]? = some r) :
    closingSize w pid j = r.size := by
  simp [closingSize, hj, hr]

/-- Every prefix of a real piece has an admissible potential. -/
theorem state_bounds {w : List Letter} {J : Span} (hj : J ∈ pieces w) (i : Nat) :
    let rs := longest ((pieceRuns w J).take i)
    0 ≤ potential rs ∧ potential rs ≤ 6 * (rs.length : Int) ∧ rs.length ≤ 8 := by
  intro rs
  have hl : rs.length ≤ 8 := longest_length_le_eight _
  have hs : ∀ r ∈ rs, 0 < r.size ∧ r.size ≤ 2 := fun _ h =>
    piece_run_short hj (List.mem_of_mem_take ((longest_spec _).1.sublist.subset h))
  have b := D3_bounds (sizes rs) (by simpa only [sizes_length] using hl) (sizes_short hs)
  rw [sizes_length] at b
  exact ⟨b.1, b.2, hl⟩

theorem fresh_nonpos {w : List Letter} {J : Span} (hj : J ∈ pieces w)
    {s : Step} (hs : s ∈ steps (pieceRuns w J))
    (hf : s.transition = .first ∨ s.transition = .newLetter) : net s ≤ 0 := by
  have eq : afterState s = s.before ++ [s.closing] := by
    rcases hf with h | h <;> simp [afterState, h]
  have len : (afterState s).length ≤ 8 := by
    rw [state_after _ _ hs]
    exact longest_length_le_eight _
  rw [eq, List.length_append, List.length_singleton] at len
  have ht := (piece_run_short hj (List.mem_of_getElem? (step_state hs).1)).2
  have h := extension (sizes s.before) s.closing.size (by rw [sizes_length]; omega) ht
  unfold net potential
  rw [eq, sizes_append]
  exact h

theorem slack_nonneg {w : List Letter} {J : Span} (hj : J ∈ pieces w)
    {s : Step} (hs : s ∈ steps (pieceRuns w J)) : 0 ≤ slack s := by
  cases h : s.transition with
  | ret old mid => simp [slack, h]
  | first =>
    have he := fresh_nonpos hj hs (Or.inl h)
    simp only [slack, h]
    omega
  | newLetter =>
    have he := fresh_nonpos hj hs (Or.inr h)
    simp only [slack, h]
    omega

/-- The payment on the emitted charge is exactly the net change. -/
theorem local_account {w : List Letter} {J : Span} {pid : Nat}
    (hj : (pieces w)[pid]? = some J) {s : Step} (hs : s ∈ steps (pieceRuns w J))
    (all : List Step) :
    net s = ((s.charge pid all).map (pay w)).getD 0 - slack s := by
  have he := closing_at hj (step_state hs).1
  cases h : s.transition with
  | first | newLetter => simp [slack, Step.charge, h]
  | ret old mid =>
    simp [net, slack, afterState, pay, Step.charge, h, he, cost3, potential, sizes]

/-- A later step discards exactly the matching first run. This uses the
actual entry length in L3, with no periodicity assumption on widths. -/
theorem later_entry {w : List Letter} {a : Charge} (ha : a ∈ scan w)
    (later : a.chain.first < a.runId) :
    ∃ old : Run, a.before = old :: a.internal := by
  obtain ⟨o⟩ := scan_origin ha
  obtain ⟨pre, he⟩ := o.suffix
  have len := (charge_tail ha).2.2 later
  rw [← he, List.length_append, List.length_cons] at len
  have hp : pre.length = 0 := by omega
  rw [List.length_eq_zero_iff.mp hp, List.nil_append] at he
  exact ⟨o.old, he.symm⟩

theorem pay_bounds {w : List Letter} {a : Charge} (ha : a ∈ scan w) :
    pay w a ≤ beta3 (sizes a.internal) ∧
    (a.chain.first < a.runId → pay w a ≤ alpha3 (sizes a.internal)) := by
  obtain ⟨o⟩ := scan_origin ha
  obtain ⟨pre, he⟩ := o.suffix
  have hb : ∀ r ∈ a.before, 0 < r.size ∧ r.size ≤ 2 := fun _ h => before_short ha h
  have hx := hb o.old (by rw [← he]; simp)
  have hp : ∀ r ∈ pre, 0 < r.size ∧ r.size ≤ 2 := by
    intro r hr
    apply hb
    rw [← he]
    simp [hr]
  have hm : ∀ r ∈ a.internal, 0 < r.size ∧ r.size ≤ 2 := fun _ h => o.internal_short h
  have close : (pieceRuns w o.piece)[a.runId]? = some o.closing :=
    (step_index o.step_at).2.1
  have ht := piece_run_short o.piece_mem (List.mem_of_getElem? close)
  have len : pre.length + 1 + a.internal.length ≤ 8 := by
    have h := (charge_tail ha).2.1
    rw [← he, List.length_append, List.length_cons] at h
    omega
  have h := return_bounds (sizes pre) (sizes a.internal) o.old.size o.closing.size
    (by simpa only [sizes_length] using len)
    (by simpa only [sizes_length] using o.rank_bounds.1)
    (sizes_short hp) (sizes_short hm) hx ht
  have price : pay w a =
      cost3 (sizes pre ++ o.old.size :: sizes a.internal) (sizes a.internal) o.closing.size := by
    unfold pay
    rw [closing_at o.piece_at close, ← he, sizes_append]; rfl
  rw [price]
  refine ⟨h.1, fun later => h.2 ?_⟩
  have l := (charge_tail ha).2.2 later
  rw [← he, List.length_append, List.length_cons] at l
  apply List.length_eq_zero_iff.mp
  rw [sizes_length]
  omega

theorem pay_le_allowance {w : List Letter} {a : Charge} (ha : a ∈ scan w) :
    pay w a ≤ allowance a := by
  obtain ⟨o⟩ := scan_origin ha
  have h := o.maximal_chain.left
  unfold allowance
  split
  · exact (pay_bounds ha).1
  · exact (pay_bounds ha).2 (by omega)

end ZiminF38.L4
