import ZiminF36

open ZiminF36

-- Expected to be rejected. "The least unavoidable length is 125276."
-- False: 125275 is unavoidable, so 125276 is not a lower bound; 125276 ≤ 125275 fails.
example : IsLeast {N : Nat | UnavoidableAt N} 125276 :=
  ⟨(unavoidableAt_iff 125276).mpr (by omega),
    fun N h => Nat.le_trans (by decide : 125276 ≤ 125275) ((unavoidableAt_iff N).mp h)⟩
