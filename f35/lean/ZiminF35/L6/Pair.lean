import ZiminF35.L5.Final

namespace ZiminF35.L6
open L3 L4

/-- Four forward quarters force at least nine reverse quarters on the same cover. -/
theorem low_forward {w : List (Fin 5)} (hw : Free 3 w) {τ} (ht : τ ∈ orders)
    (low : orderLoss w τ ≤ 1) : 3 ≤ orderLoss w.reverse (revOrder τ) := by
  obtain ⟨legal, separate, covered, f, r⟩ := L5.transfer hw ht low
  have budget : L2.sumF ((L5.family w τ).map L2.Chain.direct) ≤ 4 := by omega
  have nine := L2.cover_four (L5.family w τ) legal separate covered budget
  omega

theorem low_reverse {w : List (Fin 5)} (hw : Free 3 w) {τ} (ht : τ ∈ orders)
    (low : orderLoss w.reverse (revOrder τ) ≤ 1) : 3 ≤ orderLoss w τ := by
  simpa only [List.reverse_reverse, (reverse_order_mem ht).2.1] using
    low_forward (L5.free_reverse hw) (reverse_order_mem ht).1 low

theorem pair_loss {w : List (Fin 5)} (hw : Free 3 w) {τ} (ht : τ ∈ orders) :
    4 ≤ orderLoss w τ + orderLoss w.reverse (revOrder τ) := by
  have hp := order_loss_nonneg hw ht
  have hm := order_loss_nonneg (L5.free_reverse hw) (reverse_order_mem ht).1
  have zp := L5.zero_forward hw ht
  have zm := L5.zero_reverse hw ht
  have lp := low_forward hw ht
  have lm := low_reverse hw ht
  omega

theorem pair_pay {w : List (Fin 5)} (hw : Free 3 w) {τ} (ht : τ ∈ orders) :
    orderPay w τ + orderPay w.reverse (revOrder τ) ≤ 220 := by
  have h := pair_loss hw ht
  unfold orderLoss at h
  omega

end ZiminF35.L6
