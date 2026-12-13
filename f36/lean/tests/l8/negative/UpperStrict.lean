import ZiminF36

open ZiminF36

-- Expected to be rejected. "Every free six-letter word has length at most 125273."
-- False: the witness has length 125274; the step 125274 ≤ 125273 fails.
example : ∀ w : List Letter, Free 3 w → w.length ≤ 125273 :=
  fun w h => Nat.le_trans (upper_bound w h) (by decide)
