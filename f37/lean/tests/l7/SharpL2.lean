import ZiminF37.L2

/-! Separate lower-branch control in its own Lean process with only the accepted L2 objects. -/
open ZiminF37

example : ¬ ∀ w : List (Fin 7), Free 3 w → w.length ≤ 1735691 := excludes_shorter_upper
#print axioms ZiminF37.excludes_shorter_upper
