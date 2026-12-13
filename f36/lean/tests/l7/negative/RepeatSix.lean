import ZiminF36.L7.Final

open ZiminF36 ZiminF36.L3 ZiminF36.L4 ZiminF36.L6 ZiminF36.L7

-- Expected to be rejected. "A rank-four chain with a repeated label has at least six labels."
-- False on abcdeabcdea: the first label is doubled and F = 5.
example : (scan [0, 1, 2, 3, 4, 0, 1, 2, 3, 4, 0]).all (fun a =>
    a.internal.length != 4 ||
      !decide (∃ m ∈ used [0, 1, 2, 3, 4, 0, 1, 2, 3, 4, 0] a.chain,
        1 < multiplicity [0, 1, 2, 3, 4, 0, 1, 2, 3, 4, 0] a.chain m) ||
      decide (6 ≤ (used [0, 1, 2, 3, 4, 0, 1, 2, 3, 4, 0] a.chain).card)) = true := by
  decide +kernel
