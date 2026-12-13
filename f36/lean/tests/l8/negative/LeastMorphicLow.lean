import ZiminF36

open ZiminF36

-- Expected to be rejected. "The least morphically unavoidable length is 125274."
-- False: 125274 is morphically avoidable; the condition 125275 ≤ 125274 fails.
example : IsLeast {N : Nat | MorphicUnavoidableAt N} 125274 :=
  ⟨(morphicUnavoidableAt_iff 125274).mpr (by decide),
    fun N h => Nat.le_trans (by omega : 125274 ≤ 125275) ((morphicUnavoidableAt_iff N).mp h)⟩
