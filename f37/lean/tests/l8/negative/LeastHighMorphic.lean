import ZiminF37

open ZiminF37

-- Sets the least unavoidable length one too high under the morphic definition.
example : IsLeast {N : Nat | MorphicUnavoidableAt N} 1735694 :=
  ⟨(morphicUnavoidableAt_iff 1735694).mpr (by decide),
   fun N h => Nat.le_trans (by decide +kernel : 1735694 ≤ 1735693) ((morphicUnavoidableAt_iff N).mp h)⟩
