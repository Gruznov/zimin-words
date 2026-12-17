import ZiminF37

open ZiminF37

-- Sets the least unavoidable length one too low under the recursive definition.
example : IsLeast {N : Nat | UnavoidableAt N} 1735692 :=
  ⟨(unavoidableAt_iff 1735692).mpr (by decide +kernel),
   fun N h => Nat.le_trans (by decide : 1735692 ≤ 1735693) ((unavoidableAt_iff N).mp h)⟩
