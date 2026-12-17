import ZiminF37

open ZiminF37

-- Understates the length of the literal by one letter.
example : source.toList.length = 1735691 := by
  rw [← witness_spelling, List.length_map, witness_length]
  decide +kernel
