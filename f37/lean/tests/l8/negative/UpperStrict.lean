import ZiminF37

open ZiminF37

-- Applies a strict upper bound to the witness itself.
example : witness.length ≤ 1735691 :=
  Nat.le_trans (ZiminF37.upper_bound witness witness_free) (by decide +kernel)
