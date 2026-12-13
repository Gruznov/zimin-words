import ZiminF36.L6.Correspondence

/-!
# L6 · the exact paired payment of a rank-four chain

For a forward label with internal lengths `(a, b, c, d)` write `b(m) = width m 1`, `c(m) = width m 2`.
By the accepted L4 table (`rank_four_pay`, `rank_four_later`) a rank-four return pays `c` after a
five-run old tail and `b + c` after a six-run old tail, and every return after the first one of its
chain has a five-run tail. Hence a chain pays `Σ c` over its returns plus the *entry bonus*
`pay(first) − c(first)`, which is `0` or `b(first)` according to the actual length of the old tail
of the first return (`chain_pay_four`, `entry_bonus`).

In the opposite chain the labels are reflected, so its base payment `c` of a reflected label is `b`
of the forward label (`width_reflect_two`), and its first return is the reflection of the *last*
forward return. Its entry bonus is `0` or `c(last)`, decided by the actual old tail of the first
reverse return in the scan of `w.reverse` (`reverse_bonus`). Writing
`u = entryBonus w k`, `v = entryBonus w.reverse (opposite w k)`:

`Q = chainPay w k + chainPay w.reverse (opposite w k) = Σ_{returns of k} (b + c) + u + v`
(`pair_pay`), equivalently `Σ_{m ∈ used} mult(m)·(b(m) + c(m)) + u + v` (`pair_pay_used`), with
`0 ≤ u ≤ b(first)`, `0 ≤ v ≤ c(last)` and `u + v ≤ 4` (`bonus_bounds`). All payments are in `ℤ`.
-/

namespace ZiminF36.L6
open L3 L4

/-- The paired payment of a rank-four chain of `w` and its opposite chain of `w.reverse`. -/
def pairPay (w : List Letter) (k : ChainId) : Int := chainPay w k + chainPay w.reverse (opposite w k)

/-- The entry bonus of a chain: the actual payment of its first return minus `c` of its label. -/
def entryBonus (w : List Letter) (k : ChainId) : Int := pay (read w k 0) - width (key (read w k 0)) 2

theorem width_reflect_one {m : Mark} (h : m.middle.length = 4) : width (reflectMark m) 1 = width m 2 := by
  simpa using width_reflect h 1 (by decide)

theorem width_reflect_two {m : Mark} (h : m.middle.length = 4) : width (reflectMark m) 2 = width m 1 := by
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

private theorem key_length {w k} (hk : k ∈ chains w 4) {a} (ha : a ∈ members w k) :
    (key a).middle.length = 4 := by
  simp [key, member_rank ha, (chain_data hk).1]

private theorem first_mem {w k} (hk : k ∈ chains w 4) :
    read w k 0 ∈ members w k ∧ (read w k 0).runId = k.first := by
  obtain ⟨B1, B2, B3⟩ := chain_bounds hk
  have A := read_at hk (i := 0) (by unfold countSteps; omega)
  exact ⟨A.1, by simpa using A.2⟩

/-- A rank-four chain pays `Σ c` over its returns plus the entry bonus. -/
theorem chain_pay_four {w k} (hk : k ∈ chains w 4) :
    chainPay w k = (∑ a ∈ members w k, width (key a) 2) + entryBonus w k := by
  obtain ⟨hg, ig⟩ := first_mem hk
  have S := pay_split hk hg ig
  simp only [alpha] at S
  have G : (∑ a ∈ members w k, width (key a) 2) = ∑ m ∈ used w k, multiplicity w k m * width m 2 :=
    group_const (members w k) (fun m => width m 2)
  unfold entryBonus
  linarith [S, G]

/-- The forward entry bonus: `0` after a five-run entry, `b` of the first label after a six-run
entry. -/
theorem entry_bonus {w k} (hk : k ∈ chains w 4) :
    ((read w k 0).before.length = 5 ∧ entryBonus w k = 0) ∨
      ((read w k 0).before.length = 6 ∧ entryBonus w k = width (key (read w k 0)) 1) := by
  obtain ⟨hg, -⟩ := first_mem hk
  have rank : (read w k 0).internal.length = 4 := (member_rank hg).trans (chain_data hk).1
  unfold entryBonus
  rcases rank_four_pay (mem_members.mp hg).1 rank with ⟨h5, p⟩ | ⟨h6, p⟩
  · exact Or.inl ⟨h5, by omega⟩
  · exact Or.inr ⟨h6, by omega⟩

/-- Every later return pays exactly `c` and has a five-run old tail. -/
theorem later_pay {w k} (hk : k ∈ chains w 4) {a} (ha : a ∈ members w k) (hl : k.first < a.runId) :
    a.before.length = 5 ∧ pay a = width (key a) 2 := by
  obtain ⟨hs, rfl⟩ := mem_members.mp ha
  exact rank_four_later hs ((member_rank ha).trans (chain_data hk).1) hl

/-- The reverse entry bonus: `0` after a five-run entry of the reversed scan, `c` of the *last*
forward label after a six-run entry. -/
theorem reverse_bonus {w k} (hk : k ∈ chains w 4) :
    ((read w.reverse (opposite w k) 0).before.length = 5 ∧ entryBonus w.reverse (opposite w k) = 0) ∨
      ((read w.reverse (opposite w k) 0).before.length = 6 ∧
        entryBonus w.reverse (opposite w k) = width (key (read w k (countSteps k - 1))) 2) := by
  obtain ⟨B1, B2, B3⟩ := chain_bounds hk
  rcases entry_bonus (opposite_chain hk) with ⟨h5, e⟩ | ⟨h6, e⟩
  · exact Or.inl ⟨h5, e⟩
  · refine Or.inr ⟨h6, ?_⟩
    rw [e, mirror_read hk (i := countSteps k - 1) (j := 0) (by unfold countSteps; omega)]
    have L := read_at hk (i := countSteps k - 1) (by unfold countSteps; omega)
    exact width_reflect_one (key_length hk L.1)

/-- Bounds of the two actual bonuses. -/
theorem bonus_bounds {w k} (hk : k ∈ chains w 4) :
    0 ≤ entryBonus w k ∧ entryBonus w k ≤ width (key (read w k 0)) 1 ∧
      0 ≤ entryBonus w.reverse (opposite w k) ∧
      entryBonus w.reverse (opposite w k) ≤ width (key (read w k (countSteps k - 1))) 2 ∧
      entryBonus w k + entryBonus w.reverse (opposite w k) ≤ 4 := by
  obtain ⟨B1, B2, B3⟩ := chain_bounds hk
  have F := (mem_members.mp (first_mem hk).1).1
  have L := (mem_members.mp (read_at hk (i := countSteps k - 1) (by unfold countSteps; omega)).1).1
  have b1 := width_range F 1
  have c2 := width_range L 2
  rcases entry_bonus hk with ⟨-, u⟩ | ⟨-, u⟩ <;> rcases reverse_bonus hk with ⟨-, v⟩ | ⟨-, v⟩ <;>
    rw [u, v] <;> omega

/-- **The exact paired payment.** `Q = Σ_{returns of k} (b + c) + u + v`. -/
theorem pair_pay {w k} (hk : k ∈ chains w 4) :
    pairPay w k = (∑ a ∈ members w k, (width (key a) 1 + width (key a) 2)) +
      entryBonus w k + entryBonus w.reverse (opposite w k) := by
  have F := chain_pay_four hk
  have R := chain_pay_four (opposite_chain hk)
  have T : (∑ b ∈ members w.reverse (opposite w k), width (key b) 2) =
      ∑ a ∈ members w k, width (key (mirrorCharge w k a)) 2 :=
    sum_opposite_members hk (fun b => width (key b) 2)
  have E : (∑ a ∈ members w k, width (key (mirrorCharge w k a)) 2) = ∑ a ∈ members w k, width (key a) 1 := by
    apply Finset.sum_congr rfl
    intro a ha
    rw [(mirror_facts hk ha).2.2, width_reflect_two (key_length hk ha)]
  unfold pairPay
  rw [Finset.sum_add_distrib]
  linarith [F, R, T, E]

/-- The same identity over distinct labels with their actual multiplicities. -/
theorem pair_pay_used {w k} (hk : k ∈ chains w 4) :
    pairPay w k = (∑ m ∈ used w k, multiplicity w k m * (width m 1 + width m 2)) +
      entryBonus w k + entryBonus w.reverse (opposite w k) := by
  have G : (∑ a ∈ members w k, (width (key a) 1 + width (key a) 2)) =
      ∑ m ∈ used w k, multiplicity w k m * (width m 1 + width m 2) :=
    group_const (members w k) (fun m => width m 1 + width m 2)
  rw [pair_pay hk, G]

/-- Rank four, both readings: `P₄(w) + P₄(w.reverse) = Σ_{k ∈ chains w 4} Q(k)`. -/
theorem row_pair (w : List Letter) :
    rowPay w 4 + rowPay w.reverse 4 = ∑ k ∈ chains w 4, pairPay w k := by
  unfold pairPay
  rw [Finset.sum_add_distrib, sum_chains, ← sum_chains_opposite w (chainPay w.reverse), sum_chains]

end ZiminF36.L6
