import ZiminF37.L5.Budgets

/-!
# L5 · from chain budgets to the universal bounds `P₁ ≤ 966`, `P₂ ≤ 7560`, `P₃ ≤ 43680`, `P₄ ≤ 181440`

`P_r` is the sum of the actual payments of the chains of rank `r` (`sum_chains`, L4). Distinct chains
use disjoint sets of concrete labels (`used_unique`), and every used label of rank `r` is a legal
label in `marks r` (`used_legal`). Hence for a nonnegative weight `f` the sum over chains of the sum
over their used labels is bounded by the sum over all of `marks r` (`sum_used_le`).
Apply this to `β` and use the exact finite sums of L4. Repeats are accounted for
inside each chain. A single label may receive more than its `β` across two charges.
-/

namespace ZiminF37.L5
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

theorem row_one_le {w : List Letter} (hw : Free 3 w) : rowPay w 1 ≤ 966 :=
  (row_le_marks hw fun _ hk => (rank_one_chain hw hk).1).trans_eq beta_sum_one

theorem row_two_le {w : List Letter} (hw : Free 3 w) : rowPay w 2 ≤ 7560 :=
  (row_le_marks hw fun _ hk => (rank_two_chain hw hk).1).trans_eq beta_sum_two

theorem row_three_le {w : List Letter} (hw : Free 3 w) : rowPay w 3 ≤ 43680 :=
  (row_le_marks hw fun _ hk => (rank_three_chain hw hk).1).trans_eq beta_sum_three

theorem row_four_le {w : List Letter} (hw : Free 3 w) : rowPay w 4 ≤ 181440 :=
  (row_le_marks hw fun _ hk => rank_four_chain hw hk).trans_eq beta_sum_four

/-- Only the fifth row remains. The other contributions sum to
126 + 966 + 7560 + 43680 + 181440 + 967680 = 1201452. -/
theorem balance_five {w : List Letter} (hw : Free 3 w) :
    (w.length : Int) + H w ≤ 1201452 + rowPay w 5 := by
  have B := source_balance w
  have h1 := row_one_le hw
  have h2 := row_two_le hw
  have h3 := row_three_le hw
  have h4 := row_four_le hw
  have h6 := rank_six_le hw
  omega

theorem length_five {w : List Letter} (hw : Free 3 w) :
    (w.length : Int) ≤ 1201452 + rowPay w 5 := by
  have := balance_five hw
  have := H_nonneg hw
  omega

/-- A one-directional check with the ordinary rank-five estimate of L4. -/
theorem one_scan_length {w : List Letter} (hw : Free 3 w) : w.length ≤ 1927212 := by
  have := length_five hw
  have h5 := (row_le hw 5).trans_eq ab_sum_five
  omega

end ZiminF37.L5
