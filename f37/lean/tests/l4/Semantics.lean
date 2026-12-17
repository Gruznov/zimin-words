import ZiminF37.L4.Balance

/-! Kernel controls on words over a,…,g = 0,…,6. All charges come from the physical scan.
The expected values use the seven-letter formulas of UPPER.md §§1–2 and §4. -/

open ZiminF37 ZiminF37.L3 ZiminF37.L4

/-- Rank, old tail length k, actual payment and internal lengths, in scan order. -/
private def pays (w : List Letter) :=
  (scan w).map fun a => (a.internal.length, a.before.length, pay a, a.internal.map (·.size))

private def losses (w : List Letter) :=
  ((deleted w).card, (pieces w).length, (pieces w).map (finalPhi w),
    (pieces w).map (pieceSlack w), H w)

private def rows (w : List Letter) := [1, 2, 3, 4, 5, 6].map (rowPay w)

private def balanced (w : List Letter) : Bool :=
  (w.length : Int) + H w == 126 + (rows w).sum && (rows w).sum == totalPay w

private def slacks (w : List Letter) := (pieces w).map fun J => (steps (pieceRuns w J)).map slack
private def tailPhi (w : List Letter) :=
  let t := longest (pieceRuns w ⟨0, w.length⟩)
  (phiLow t, phiHigh t, phi t)

-- No nonempty pieces. Both unused allowances contribute even though the scan is empty.
example : losses [] = (0, 0, [], [], 126) := by decide +kernel
example : (deletionLoss [], pieceLoss [], finalLoss [], slackLoss []) = (14, 112, 0, 0) := by
  decide +kernel
example : rows [] = [0, 0, 0, 0, 0, 0] ∧ pays [] = [] := by decide +kernel
example : phi [] = 14 := by decide +kernel

-- The two branches coincide at k = 4 for both lengths of the last run.
example : tailPhi [0, 1, 2, 3] = (7, 7, 7) := by decide +kernel
example : tailPhi [0, 1, 2, 3, 3] = (6, 6, 6) := by decide +kernel
example : tailPhi [0, 1, 2, 3, 4] = (5, 6, 6) := by decide +kernel
example : tailPhi [0, 1, 2, 3, 3, 4, 4, 5, 5, 6, 6] = (0, 0, 0) := by decide +kernel
example : slacks [0, 1, 2, 3, 4, 5, 6] = [[0, 1, 1, 1, 0, 0, 0]] := by decide +kernel
example : slacks [0, 0, 1, 1, 2, 2, 3, 4, 5, 6] = [[0, 0, 0, 0, 0, 0, 0]] := by decide +kernel
example : losses [0, 1, 2, 3, 4, 5, 6] = (0, 1, [4], [3], 119) := by decide +kernel

-- Cuts at run lengths 3 to 6. The right piece starts with a single letter only at length 3.
example : losses [0, 0, 0, 1] = (0, 2, [12, 11], [0, 1], 122) := by decide +kernel
example : losses [0, 0, 0, 0, 1] = (0, 2, [12, 11], [0, 0], 121) := by decide +kernel
example : losses [0, 0, 0, 0, 0, 1] = (1, 2, [12, 11], [0, 0], 120) := by decide +kernel
example : losses [0, 0, 0, 0, 0, 0, 1] = (2, 2, [12, 11], [0, 0], 119) := by decide +kernel

-- Seven runs of length six realize both extrema at once. The endpoint pieces are single
-- double runs; all six interior pieces contain two double runs. The remaining loss is 84.
private def sevenLong : List Letter := ([0, 1, 2, 3, 4, 5, 6] : List Letter).flatMap (List.replicate 6)
example : losses sevenLong =
    (14, 8, [12, 10, 10, 10, 10, 10, 10, 12], List.replicate 8 0, 84) := by decide +kernel
example : (deletionLoss sevenLong, pieceLoss sevenLong, totalPay sevenLong) = (0, 0, 0) := by
  decide +kernel

-- All 21 admissible pairs (rank, k). Each word has exactly one return.
example : pays [0, 1, 0] = [(1, 2, 1, [1])] := by decide +kernel
example : pays [2, 0, 1, 0] = [(1, 3, 3, [1])] := by decide +kernel
example : pays [3, 2, 0, 1, 0] = [(1, 4, 5, [1])] := by decide +kernel
example : pays [4, 3, 2, 0, 1, 0] = [(1, 5, 6, [1])] := by decide +kernel
example : pays [5, 4, 3, 2, 0, 1, 0] = [(1, 6, 7, [1])] := by decide +kernel
example : pays [6, 5, 4, 3, 2, 0, 1, 0] = [(1, 7, 8, [1])] := by decide +kernel
example : pays [0, 1, 2, 0] = [(2, 3, 1, [1, 1])] := by decide +kernel
example : pays [3, 0, 1, 2, 0] = [(2, 4, 3, [1, 1])] := by decide +kernel
example : pays [4, 3, 0, 1, 2, 0] = [(2, 5, 4, [1, 1])] := by decide +kernel
example : pays [5, 4, 3, 0, 1, 2, 0] = [(2, 6, 5, [1, 1])] := by decide +kernel
example : pays [6, 5, 4, 3, 0, 1, 2, 0] = [(2, 7, 6, [1, 1])] := by decide +kernel
example : pays [0, 1, 2, 3, 0] = [(3, 4, 1, [1, 1, 1])] := by decide +kernel
example : pays [4, 0, 1, 2, 3, 0] = [(3, 5, 2, [1, 1, 1])] := by decide +kernel
example : pays [5, 4, 0, 1, 2, 3, 0] = [(3, 6, 3, [1, 1, 1])] := by decide +kernel
example : pays [6, 5, 4, 0, 1, 2, 3, 0] = [(3, 7, 4, [1, 1, 1])] := by decide +kernel
example : pays [0, 1, 2, 3, 4, 0] = [(4, 5, 1, [1, 1, 1, 1])] := by decide +kernel
example : pays [5, 0, 1, 2, 3, 4, 0] = [(4, 6, 2, [1, 1, 1, 1])] := by decide +kernel
example : pays [6, 5, 0, 1, 2, 3, 4, 0] = [(4, 7, 3, [1, 1, 1, 1])] := by decide +kernel
example : pays [0, 1, 2, 3, 4, 5, 0] = [(5, 6, 1, [1, 1, 1, 1, 1])] := by decide +kernel
example : pays [6, 0, 1, 2, 3, 4, 5, 0] = [(5, 7, 2, [1, 1, 1, 1, 1])] := by decide +kernel
example : pays [0, 1, 2, 3, 4, 5, 6, 0] = [(6, 7, 1, [1, 1, 1, 1, 1, 1])] := by decide +kernel

-- Attain the full-entry maxima in ranks 1–3 by doubling v₄…v₆, v₄…v₅ and v₄ respectively.
example : pays [6, 5, 4, 3, 3, 2, 2, 0, 0, 1, 0] = [(1, 7, 11, [1])] := by decide +kernel
example : pays [6, 5, 4, 3, 3, 0, 0, 1, 2, 0] = [(2, 7, 8, [1, 1])] := by decide +kernel
example : pays [6, 5, 4, 0, 0, 1, 2, 3, 0] = [(3, 7, 5, [1, 1, 1])] := by decide +kernel

-- The same rank-four label abccdea pays c, b+c, a+b+c depending on k.
example : pays [0, 1, 2, 2, 3, 4, 0] = [(4, 5, 1, [1, 2, 1, 1])] := by decide +kernel
example : pays [5, 0, 1, 2, 2, 3, 4, 0] = [(4, 6, 3, [1, 2, 1, 1])] := by decide +kernel
example : pays [6, 5, 0, 1, 2, 2, 3, 4, 0] = [(4, 7, 4, [1, 2, 1, 1])] := by decide +kernel

-- Rank five, an entry followed by a continuation. The extra b is paid only once.
private def rankFive : List Letter := [6, 0, 1, 2, 2, 3, 4, 5, 0, 1]
example : pays rankFive =
    [(5, 7, 3, [1, 2, 1, 1, 1]), (5, 6, 1, [2, 1, 1, 1, 1])] := by decide +kernel
example : rows rankFive = [0, 0, 0, 0, 4, 0] := by decide +kernel

-- Rank six exchanges c and d on reversal, so equality of the two payments is false.
private def rankSix : List Letter := [0, 1, 2, 3, 3, 4, 5, 6, 0]
example : pays rankSix = [(6, 7, 2, [1, 1, 2, 1, 1, 1])] := by decide +kernel
example : pays rankSix.reverse = [(6, 7, 1, [1, 1, 1, 2, 1, 1])] := by decide +kernel

-- Equal rank-six labels start seven letters apart (overlap) or eight (adjacency).
private def overlap : List Letter := [0, 1, 2, 3, 4, 5, 6, 0, 1, 2, 3, 4, 5, 6, 0]
private def adjacent : List Letter := [0, 1, 2, 3, 4, 5, 6, 0, 0, 1, 2, 3, 4, 5, 6, 0]
private def starts (w : List Letter) :=
  ((scan w).filter (·.label == [0, 1, 2, 3, 4, 5, 6, 0])).map Charge.start
example : starts overlap = [0, 7] ∧ starts adjacent = [0, 8] := by decide +kernel
example : rows overlap = [0, 0, 0, 0, 0, 8] ∧ rows adjacent = [0, 0, 0, 0, 0, 9] := by
  decide +kernel

-- The rank-two chain precedes a cut, and two rank-one chains follow it.
private def mixed : List Letter := [0, 1, 2, 0, 1, 2, 0, 0, 0, 3, 4, 3, 5, 3, 5]
example : losses mixed = (0, 2, [8, 11], [2, 3], 122) ∧ rows mixed = [7, 4, 0, 0, 0, 0] := by
  decide +kernel
example : [[], [0, 1, 2, 3, 4, 5, 6], [6, 5, 4, 0, 0, 1, 2, 3, 0],
    [6, 5, 0, 1, 2, 2, 3, 4, 0], rankFive, rankSix, rankSix.reverse, overlap, adjacent,
    mixed].all balanced = true := by decide +kernel
