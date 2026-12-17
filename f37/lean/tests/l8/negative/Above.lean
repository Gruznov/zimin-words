import ZiminF37

open ZiminF37

-- Claims that an avoiding word exists at the threshold under the recursive definition.
example : ¬ UnavoidableAt 1735693 :=
  fun h => absurd ((unavoidableAt_iff 1735693).mp h) (by decide +kernel)
