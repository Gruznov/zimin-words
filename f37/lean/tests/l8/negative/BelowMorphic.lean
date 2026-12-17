import ZiminF37

open ZiminF37

-- Claims unavoidability at the witness length under the morphic definition.
example : MorphicUnavoidableAt 1735692 :=
  (morphicUnavoidableAt_iff 1735692).mpr (by decide +kernel)
