import tests.l6.Semantics
open ZiminF35.L4 BoundaryWords TestF35L6

example : orderPay w0 abcd ≤ 110 := by
  rw [pay0.1]
  decide
