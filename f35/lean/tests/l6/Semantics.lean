import tests.l6.Boundary
import ZiminF35.L6.Final

open ZiminF35 ZiminF35.L3 ZiminF35.L4 ZiminF35.L6 BoundaryWords
namespace TestF35L6

private theorem payments {w : List Letter} {i j : Int}
    (h : orderLoss w abcd = i ∧ orderLoss w.reverse (revOrder abcd) = j) :
    orderPay w abcd = 112 - i ∧ orderPay w.reverse (revOrder abcd) = 112 - j := by
  obtain ⟨hp, hm⟩ := h
  unfold orderLoss at hp hm
  constructor <;> omega

theorem pay0 : orderPay w0 abcd = 112 ∧ orderPay w0.reverse (revOrder abcd) = 108 := payments boundary0
theorem pay1 : orderPay w1 abcd = 111 ∧ orderPay w1.reverse (revOrder abcd) = 109 := payments boundary1
theorem pay2 : orderPay w2 abcd = 110 ∧ orderPay w2.reverse (revOrder abcd) = 110 := payments boundary2
theorem pay3 : orderPay w3 abcd = 109 ∧ orderPay w3.reverse (revOrder abcd) = 111 := payments boundary3
theorem pay4 : orderPay w4 abcd = 108 ∧ orderPay w4.reverse (revOrder abcd) = 112 := payments boundary4

example : [w0,w1,w2,w3,w4].map List.length = [149,149,149,149,149] := rfl
example : revOrder abcd = [0,3,2,1] := by decide
example : 3 ≤ orderLoss w1.reverse (revOrder abcd) :=
  low_forward free1 abcd_mem (by rw [boundary1.1])
example : 3 ≤ orderLoss w3 abcd :=
  low_reverse free3 abcd_mem (by rw [boundary3.2])
example : orderPay w4.reverse (revOrder abcd) + orderPay w4 abcd ≤ 220 := by
  simpa only [List.reverse_reverse, (reverse_order_mem abcd_mem).2.1] using
    pair_pay (L5.free_reverse free4) (reverse_order_mem abcd_mem).1
example : orderPay [0,1,2,0] abcd = 0 ∧ orderPay [0,2,1,0] (revOrder abcd) = 0 := by
  constructor <;> rw [payment] <;> decide +kernel
example : ([] : List Letter).length ≤ 10630 :=
  ZiminF35.upper_bound [] (free_of_checkFree (by decide))
example : ([0,1,2,0] : List Letter).length ≤ 10630 :=
  ZiminF35.upper_bound _ (free_of_checkFree (by decide))
end TestF35L6
