import ZiminF36

open ZiminF36

-- Expected to be rejected. "Every word of length 125274 over six letters contains Z₃."
-- False: the witness of length 125274 is free; the threshold condition 125275 ≤ 125274 fails.
example : UnavoidableAt 125274 := (unavoidableAt_iff 125274).mpr (by decide)
