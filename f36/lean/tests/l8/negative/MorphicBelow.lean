import ZiminF36

open ZiminF36

-- Expected to be rejected. "Every word of length 125274 has a nonerasing morphic image of Z₃."
-- False: the witness avoids it; the threshold condition 125275 ≤ 125274 fails.
example : MorphicUnavoidableAt 125274 := (morphicUnavoidableAt_iff 125274).mpr (by decide)
