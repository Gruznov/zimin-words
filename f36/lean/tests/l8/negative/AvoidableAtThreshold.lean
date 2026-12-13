import ZiminF36

open ZiminF36

-- Expected to be rejected. "Some word of length 125275 over six letters avoids Z₃."
-- False by the universal upper bound; the condition ¬ 125275 ≤ 125275 fails.
example : ¬ UnavoidableAt 125275 := fun h => absurd ((unavoidableAt_iff 125275).mp h) (by decide)
