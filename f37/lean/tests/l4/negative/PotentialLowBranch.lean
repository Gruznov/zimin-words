import ZiminF37.L4.Balance

open ZiminF37 ZiminF37.L3 ZiminF37.L4

-- Extends the lower branch to k = 5, giving 5 instead of 6 for abcde.
example : phi (longest (pieceRuns [0, 1, 2, 3, 4] ⟨0, 5⟩)) =
    phiLow (longest (pieceRuns [0, 1, 2, 3, 4] ⟨0, 5⟩)) := by decide +kernel
