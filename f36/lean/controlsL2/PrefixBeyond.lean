import ZiminF36.L2

open ZiminF36

-- The requested prefix is one letter longer than the entire witness.
example : (witness.take 125275).length = 125275 ∧ Free 3 (witness.take 125275) :=
  free_prefix 125275 (by decide)
