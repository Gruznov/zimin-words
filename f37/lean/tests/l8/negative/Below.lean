import ZiminF37

open ZiminF37

-- Claims unavoidability at the witness length under the recursive definition.
example : UnavoidableAt 1735692 :=
  (unavoidableAt_iff 1735692).mpr (by decide +kernel)
