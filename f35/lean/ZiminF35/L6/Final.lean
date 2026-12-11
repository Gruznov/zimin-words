import ZiminF35.L6.Pair

namespace ZiminF35
namespace L6
open L3 L4

/-- Reversal permutes the entire finite set of oriented four-letter orders. -/
theorem reindex_orders (f : List Letter → Int) :
    ∑ τ ∈ orders, f (revOrder τ) = ∑ σ ∈ orders, f σ := by
  apply Finset.sum_bij (fun τ _ => revOrder τ)
  · exact fun _ ht => (reverse_order_mem ht).1
  · intro a ha b hb eq
    simpa only [(reverse_order_mem ha).2.1, (reverse_order_mem hb).2.1] using
      congrArg revOrder eq
  · intro b hb
    exact ⟨revOrder b, (reverse_order_mem hb).1, (reverse_order_mem hb).2.1⟩
  · intros
    rfl

theorem row_three_pair {w : List (Fin 5)} (hw : Free 3 w) :
    rowPay w 3 + rowPay w.reverse 3 ≤ 6600 := by
  rw [row_three_partition, row_three_partition, ← reindex_orders (orderPay w.reverse),
    ← Finset.sum_add_distrib]
  calc
    _ ≤ ∑ _τ ∈ orders, (220 : Int) := Finset.sum_le_sum (fun _ ht => pair_pay hw ht)
    _ = 6600 := by simp [order_card]

/-- Add both real scan balances before eliminating the third rank. -/
theorem twice_length {w : List (Fin 5)} (hw : Free 3 w) :
    2 * (w.length : Int) ≤ 21260 := by
  have hr := L5.free_reverse hw
  have forward := source_upper w hw
  have backward := source_upper w.reverse hr
  rw [List.length_reverse] at backward
  have p1 := row_one_le hw
  have p2 := row_two_le hw
  have p4 := row_four_le hw
  have m1 := row_one_le hr
  have m2 := row_two_le hr
  have m4 := row_four_le hr
  have p3 := row_three_pair hw
  omega

end L6

theorem upper_bound (w : List (Fin 5)) (hw : Free 3 w) : w.length ≤ 10630 := by
  have h := L6.twice_length hw
  omega

end ZiminF35
