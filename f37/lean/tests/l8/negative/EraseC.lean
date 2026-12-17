import ZiminF37

open ZiminF37

-- Allows two touching copies of aba by taking the image of C to be empty.
example : Contains 3 ([0,1,0,0,1,0] : List Letter) :=
  (contains_iff_explicit _).mpr
    ⟨[0], [1], [], by decide, by decide, by decide +kernel, [], [], rfl⟩
