import tests.l6.Semantics
open ZiminF35.L4 BoundaryWords

example : orderLoss w1 abcd ≤ 1 → 4 ≤ orderLoss w1.reverse (revOrder abcd) := by
  rw [boundary1.1, boundary1.2]
  decide
