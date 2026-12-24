import ZiminF38.L5.Budgets
import ZiminF38.L5.Sums

/-! # L5 · sum each label once across maximal chains -/
namespace ZiminF38.L5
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


theorem row_le_marks {w : List Letter} (hw : Free 3 w) {r : Nat} (f : Mark → Int)
    (hf : ∀ m ∈ marks r, 0 ≤ f m)
    (hchain : ∀ k ∈ chains w r, chainPay w k ≤ ∑ m ∈ used w k, f m) :
    rowPay w r ≤ ∑ m ∈ marks r, f m := by
  rw [← sum_chains]
  exact (Finset.sum_le_sum hchain).trans (sum_used_le hw r f hf)

theorem small_row {w : List Letter} (hw : Free 3 w) {r : Nat} (hr : 1 ≤ r ∧ r ≤ 5) :
    rowPay w r ≤ ∑ m ∈ marks r, beta r m := by
  apply row_le_marks hw _ _ (fun _ hk => (small_chain hw hr hk).1)
  intro m hm
  have := small_prices hr hm
  have := margin_facts hr
  omega

theorem row_1 {w : List Letter} (hw : Free 3 w) : rowPay w 1 ≤ 4536 :=
  (small_row hw (r := 1) (by decide)).trans_eq budget_sum_1

theorem row_2 {w : List Letter} (hw : Free 3 w) : rowPay w 2 ≤ 44352 :=
  (small_row hw (r := 2) (by decide)).trans_eq budget_sum_2

theorem row_3 {w : List Letter} (hw : Free 3 w) : rowPay w 3 ≤ 342720 :=
  (small_row hw (r := 3) (by decide)).trans_eq budget_sum_3

theorem row_4 {w : List Letter} (hw : Free 3 w) : rowPay w 4 ≤ 2042880 :=
  (small_row hw (r := 4) (by decide)).trans_eq budget_sum_4

theorem row_5 {w : List Letter} (hw : Free 3 w) : rowPay w 5 ≤ 8709120 :=
  (small_row hw (r := 5) (by decide)).trans_eq budget_sum_5

theorem row_7 {w : List Letter} (hw : Free 3 w) : rowPay w 7 ≤ 46448640 := by
  refine (row_le_marks hw _ ?_ (fun _ hk => seven_chain hw hk)).trans_eq budget_sum_7
  intro m _
  have := seven_price m
  omega

theorem row_6_coarse {w : List Letter} (hw : Free 3 w) : rowPay w 6 ≤ 34836480 := by
  refine (row_le_marks hw _ ?_ (fun _ hk => six_coarse hw hk)).trans_eq coarse_sum_6
  intro m _
  have a := width_nonneg m 1
  have b := width_nonneg m 2
  have c := width_nonneg m 3
  have d := width_nonneg m 4
  simp [beta, firstPrice, alpha, laterPrice]; omega

end ZiminF38.L5
