import ZiminF37.L6.Correspondence

/-!
# L6 · Paired payment of one maximal rank-five chain

The central width c survives reflection, while b reflects to d. The two
entry bonuses are computed from separate scans, even at a cut through
a triple. The exact sum is twice the central cost plus both bonuses.
-/

namespace ZiminF37.L6
open L3 L4

/-- The paired payment of a rank-five chain of `w` and its opposite chain of `w.reverse`. -/
def pairPay (w : List Letter) (k : ChainId) : Int := chainPay w k + chainPay w.reverse (opposite w k)

/-- The entry bonus of a chain: the actual payment of its first return minus `c` of its label. -/
def entryBonus (w : List Letter) (k : ChainId) : Int := pay (read w k 0) - width (key (read w k 0)) 2

theorem width_reflect_one {m : Mark} (h : m.middle.length = 5) : width (reflectMark m) 1 = width m 3 := by
  simpa using width_reflect h 1 (by decide)

theorem width_reflect_two {m : Mark} (h : m.middle.length = 5) : width (reflectMark m) 2 = width m 2 := by
  simpa using width_reflect h 2 (by decide)

/-- Internal lengths of an actual label are between zero and two (zero outside the label). -/
theorem width_range {w : List Letter} {a : Charge} (ha : a ∈ scan w) (i : Nat) :
    0 ≤ width (key a) i ∧ width (key a) i ≤ 2 := by
  rw [width_key]
  cases h : a.internal[i]? with
  | none => simp
  | some r =>
    have := internal_bounds ha (List.mem_of_getElem? h)
    simp; omega

private theorem key_length {w k} (hk : k ∈ chains w 5) {a} (ha : a ∈ members w k) :
    (key a).middle.length = 5 := by
  simp [key, member_rank ha, (chain_data hk).1]

theorem first_mem {w k} (hk : k ∈ chains w 5) :
    read w k 0 ∈ members w k ∧ (read w k 0).runId = k.first := by
  obtain ⟨B1, B2, B3⟩ := chain_bounds hk
  have A := read_at hk (i := 0) (by unfold countSteps; omega)
  exact ⟨A.1, by simpa using A.2⟩

/-- A rank-five chain pays `Σ c` over its returns plus the entry bonus. -/
theorem chain_pay_five {w k} (hk : k ∈ chains w 5) :
    chainPay w k = (∑ a ∈ members w k, width (key a) 2) + entryBonus w k := by
  obtain ⟨hg, ig⟩ := first_mem hk
  have S := pay_split hk hg ig
  simp only [alpha] at S
  have G : (∑ a ∈ members w k, width (key a) 2) = ∑ m ∈ used w k, multiplicity w k m * width m 2 :=
    group_const (members w k) (fun m => width m 2)
  unfold entryBonus
  linarith [S, G]

/-- The forward entry bonus: `0` after a six-run entry, `b` of the first label after a seven-run
entry. -/
theorem entry_bonus {w k} (hk : k ∈ chains w 5) :
    ((read w k 0).before.length = 6 ∧ entryBonus w k = 0) ∨
      ((read w k 0).before.length = 7 ∧ entryBonus w k = width (key (read w k 0)) 1) := by
  obtain ⟨hg, -⟩ := first_mem hk
  have rank : (read w k 0).internal.length = 5 := (member_rank hg).trans (chain_data hk).1
  unfold entryBonus
  rcases rank_five_pay (mem_members.mp hg).1 rank with ⟨shortTail, p⟩ | ⟨fullTail, p⟩
  · exact Or.inl ⟨shortTail, by omega⟩
  · exact Or.inr ⟨fullTail, by omega⟩

/-- Every later return pays exactly `c` and has a six-run old tail. -/
theorem later_pay {w k} (hk : k ∈ chains w 5) {a} (ha : a ∈ members w k) (hl : k.first < a.runId) :
    a.before.length = 6 ∧ pay a = width (key a) 2 := by
  obtain ⟨hs, rfl⟩ := mem_members.mp ha
  exact rank_five_later hs ((member_rank ha).trans (chain_data hk).1) hl

/-- The reverse entry bonus: `0` after a six-run entry of the reversed scan, `d` of the *last*
forward label after a seven-run entry. -/
theorem reverse_bonus {w k} (hk : k ∈ chains w 5) :
    ((read w.reverse (opposite w k) 0).before.length = 6 ∧ entryBonus w.reverse (opposite w k) = 0) ∨
      ((read w.reverse (opposite w k) 0).before.length = 7 ∧
        entryBonus w.reverse (opposite w k) = width (key (read w k (countSteps k - 1))) 3) := by
  obtain ⟨B1, B2, B3⟩ := chain_bounds hk
  rcases entry_bonus (opposite_chain hk) with ⟨shortTail, e⟩ | ⟨fullTail, e⟩
  · exact Or.inl ⟨shortTail, e⟩
  · refine Or.inr ⟨fullTail, ?_⟩
    rw [e, mirror_read hk (i := countSteps k - 1) (j := 0) (by unfold countSteps; omega)]
    have L := read_at hk (i := countSteps k - 1) (by unfold countSteps; omega)
    exact width_reflect_one (key_length hk L.1)

/-- Bounds of the two actual bonuses. -/
theorem bonus_bounds {w k} (hk : k ∈ chains w 5) :
    0 ≤ entryBonus w k ∧ entryBonus w k ≤ width (key (read w k 0)) 1 ∧
      0 ≤ entryBonus w.reverse (opposite w k) ∧
      entryBonus w.reverse (opposite w k) ≤ width (key (read w k (countSteps k - 1))) 3 ∧
      entryBonus w k + entryBonus w.reverse (opposite w k) ≤ 4 := by
  obtain ⟨B1, B2, B3⟩ := chain_bounds hk
  have F := (mem_members.mp (first_mem hk).1).1
  have L := (mem_members.mp (read_at hk (i := countSteps k - 1) (by unfold countSteps; omega)).1).1
  have b1 := width_range F 1
  have d3 := width_range L 3
  rcases entry_bonus hk with ⟨-, u⟩ | ⟨-, u⟩ <;> rcases reverse_bonus hk with ⟨-, v⟩ | ⟨-, v⟩ <;>
    rw [u, v] <;> omega

/-- **The exact paired payment.** `Q = 2 Σ_{returns of k} c + u + v`. -/
theorem pair_pay {w k} (hk : k ∈ chains w 5) :
    pairPay w k = 2 * (∑ a ∈ members w k, width (key a) 2) +
      entryBonus w k + entryBonus w.reverse (opposite w k) := by
  have F := chain_pay_five hk
  have R := chain_pay_five (opposite_chain hk)
  have T : (∑ b ∈ members w.reverse (opposite w k), width (key b) 2) =
      ∑ a ∈ members w k, width (key (mirrorCharge w k a)) 2 :=
    sum_opposite_members hk (fun b => width (key b) 2)
  have E : (∑ a ∈ members w k, width (key (mirrorCharge w k a)) 2) = ∑ a ∈ members w k, width (key a) 2 := by
    apply Finset.sum_congr rfl
    intro a ha
    rw [(mirror_facts hk ha).2.2, width_reflect_two (key_length hk ha)]
  unfold pairPay
  linarith [F, R, T, E]

/-- The same identity over distinct labels with their actual multiplicities. -/
theorem pair_pay_used {w k} (hk : k ∈ chains w 5) :
    pairPay w k = 2 * (∑ m ∈ used w k, multiplicity w k m * width m 2) +
      entryBonus w k + entryBonus w.reverse (opposite w k) := by
  have G : (∑ a ∈ members w k, width (key a) 2) =
      ∑ m ∈ used w k, multiplicity w k m * width m 2 :=
    group_const (members w k) (fun m => width m 2)
  rw [pair_pay hk, G]

/-- Rank five, both readings: `P₅(w) + P₅(w.reverse) = Σ_{k ∈ chains w 5} Q(k)`. -/
theorem row_pair (w : List Letter) :
    rowPay w 5 + rowPay w.reverse 5 = ∑ k ∈ chains w 5, pairPay w k := by
  unfold pairPay
  rw [Finset.sum_add_distrib, sum_chains, ← sum_chains_opposite w (chainPay w.reverse), sum_chains]

/-- Scaled weight U of a forward label with internal widths (a,b,c,d,e). -/
def phaseWeight (m : Mark) : Int := 3 * (2 * width m 2 + width m 1 + width m 3)

/-- Boundary term in the telescoping identity, with both ends included even at N = 1. -/
def endWeight (w : List Letter) (k : ChainId) : Int :=
  3 * (width (key (read w k 0)) 1 + width (key (read w k 0)) 2 +
    width (key (read w k (countSteps k - 1))) 2 + width (key (read w k (countSteps k - 1))) 3)

end ZiminF37.L6
