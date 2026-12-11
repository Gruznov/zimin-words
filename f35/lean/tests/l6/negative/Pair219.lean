import tests.l6.Semantics
open ZiminF35.L4 BoundaryWords TestF35L6

example : orderPay w2 abcd + orderPay w2.reverse (revOrder abcd) ≤ 219 := by
  rw [pay2.1, pay2.2]
  decide
