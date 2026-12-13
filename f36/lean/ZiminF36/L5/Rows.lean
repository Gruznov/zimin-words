import ZiminF36.L5.Budgets

/-!
# L5 · from chain budgets to the universal bounds `P₁ ≤ 570`, `P₂ ≤ 3360`, `P₃ ≤ 12960`

`P_r` is the sum of the actual payments of the chains of rank `r` (`sum_chains`, L4). Distinct chains
use disjoint sets of concrete labels (`used_unique`), and every used label of rank `r` is a legal
label in `marks r` (`used_legal`). Hence for a nonnegative weight `f` the sum over chains of the sum
over their used labels is at most the sum over all of `marks r` (`sum_used_le`): unused labels
contribute their whole nonnegative weight. With the chain budgets of `Budgets.lean`, the weight
`β ≥ 0` and the L4 sums `Σ_{marks r} β = 570, 3360, 12960` this gives the three bounds. Repeats are
accounted inside the chains, not by a per-label bound: a single label may receive more than its `β`
(`efabcdabcda` in the tests).
-/

namespace ZiminF36.L5
open L3 L4

/-- Summing a nonnegative weight over the labels used by the chains of one rank. -/
theorem sum_used_le {w : List Letter} (hw : Free 3 w) (r : Nat) (f : Mark → Int)
    (hf : ∀ m ∈ marks r, 0 ≤ f m) :
    ∑ k ∈ chains w r, ∑ m ∈ used w k, f m ≤ ∑ m ∈ marks r, f m := by
  have disj : (↑(chains w r) : Set ChainId).PairwiseDisjoint (used w) := by
    intro k _ l _ hne
    show Disjoint (used w k) (used w l)
    exact Finset.disjoint_left.mpr fun _ hk hl => hne (used_unique hw hk hl)
  rw [← Finset.sum_biUnion disj]
  apply Finset.sum_le_sum_of_subset_of_nonneg
  · intro m hm
    obtain ⟨k, hk, hm⟩ := Finset.mem_biUnion.mp hm
    exact used_legal hk hm
  · intro m hm _
    exact hf m hm

/-- `P_r ≤ Σ_{marks r} β` once every chain of rank `r` respects its budget. -/
theorem row_le_marks {w : List Letter} (hw : Free 3 w) {r : Nat}
    (hchain : ∀ k ∈ chains w r, chainPay w k ≤ ∑ m ∈ used w k, beta r m) :
    rowPay w r ≤ ∑ m ∈ marks r, beta r m := by
  rw [← sum_chains]
  calc ∑ k ∈ chains w r, chainPay w k ≤ ∑ k ∈ chains w r, ∑ m ∈ used w k, beta r m :=
        Finset.sum_le_sum hchain
    _ ≤ ∑ m ∈ marks r, beta r m := sum_used_le hw r (beta r) (fun m _ => beta_nonneg r m)

theorem row_one_le {w : List Letter} (hw : Free 3 w) : rowPay w 1 ≤ 570 :=
  (row_le_marks hw fun _ hk => (rank_one_chain hw hk).1).trans_eq beta_sum_one

theorem row_two_le {w : List Letter} (hw : Free 3 w) : rowPay w 2 ≤ 3360 :=
  (row_le_marks hw fun _ hk => (rank_two_chain hw hk).1).trans_eq beta_sum_two

theorem row_three_le {w : List Letter} (hw : Free 3 w) : rowPay w 3 ≤ 12960 :=
  (row_le_marks hw fun _ hk => rank_three_chain hw hk).trans_eq beta_sum_three

/-- Integration with L4: `|w| + H ≤ 96 + 570 + 3360 + 12960 + P₄ + 69120 = 86106 + P₄`. -/
theorem balance_four {w : List Letter} (hw : Free 3 w) :
    (w.length : Int) + H w ≤ 86106 + rowPay w 4 := by
  have B := source_balance w
  have h1 := row_one_le hw
  have h2 := row_two_le hw
  have h3 := row_three_le hw
  have h5 := rank_five_le hw
  linarith

theorem length_four {w : List Letter} (hw : Free 3 w) : (w.length : Int) ≤ 86106 + rowPay w 4 := by
  have := balance_four hw
  have := H_nonneg hw
  linarith

end ZiminF36.L5
