import ZiminF37

open ZiminF37

-- Sets the least unavoidable length one too low under the morphic definition.
example : IsLeast {N : Nat | MorphicUnavoidableAt N} 1735692 :=
  ⟨(morphicUnavoidableAt_iff 1735692).mpr (by decide +kernel),
   fun N h => Nat.le_trans (by decide : 1735692 ≤ 1735693) ((morphicUnavoidableAt_iff N).mp h)⟩
