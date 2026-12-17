import ZiminF37

open ZiminF37

-- Sets the least unavoidable length one too high under the recursive definition.
example : IsLeast {N : Nat | UnavoidableAt N} 1735694 :=
  ⟨(unavoidableAt_iff 1735694).mpr (by decide),
   fun N h => Nat.le_trans (by decide +kernel : 1735694 ≤ 1735693) ((unavoidableAt_iff N).mp h)⟩
