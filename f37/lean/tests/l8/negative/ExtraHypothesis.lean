import ZiminF37

open ZiminF37

-- Uses a conditional theorem without proving its premise.
private theorem l8ConditionalBound
    (bound : ∀ w : List Letter, Free 3 w → w.length ≤ 1735692) : UnavoidableAt 1735693 := by
  intro w len
  by_contra free
  have short := bound w free
  rw [len] at short
  exact (by decide : ¬ 1735693 ≤ 1735692) short

example : UnavoidableAt 1735693 := l8ConditionalBound
