import ZiminF35.L6.Final
open ZiminF35 ZiminF35.L4 ZiminF35.L6

section
variable (w τ : List (Fin 5)) (hw : Free 3 w) (ht : τ ∈ orders)

example : orderLoss w τ ≤ 1 → 3 ≤ orderLoss w.reverse (revOrder τ) := low_forward hw ht
example : orderLoss w.reverse (revOrder τ) ≤ 1 → 3 ≤ orderLoss w τ := low_reverse hw ht
example : 4 ≤ orderLoss w τ + orderLoss w.reverse (revOrder τ) := pair_loss hw ht
example : orderPay w τ + orderPay w.reverse (revOrder τ) ≤ 220 := pair_pay hw ht
example (f : List (Fin 5) → Int) : ∑ t ∈ orders, f (revOrder t) = ∑ t ∈ orders, f t :=
  reindex_orders f
example : rowPay w 3 + rowPay w.reverse 3 ≤ 6600 := row_three_pair hw
example : 2 * (w.length : Int) ≤ 21260 := twice_length hw
example : w.length ≤ 10630 := ZiminF35.upper_bound w hw
end
