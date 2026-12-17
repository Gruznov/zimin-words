import ZiminF37

open ZiminF37

-- Claims that an avoiding word exists at the threshold under the morphic definition.
example : ¬ MorphicUnavoidableAt 1735693 :=
  fun h => absurd ((morphicUnavoidableAt_iff 1735693).mp h) (by decide +kernel)
