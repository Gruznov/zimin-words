import ZiminF37.L5.Repeats

/-! Concrete controls for the chain calculation in UPPER.md §3.
Letters a,…,g are 0,…,6. All charges, positions, chain identifiers and keys come from the scan. -/

open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L5

private def entries (w : List Letter) (r : Nat) :=
  (scan w).filter fun a => a.chain.rank == r && a.runId == a.chain.first

/-- Piece, first and last run indices, number of distinct and doubled labels, entry multiplicity,
entry payment, chain payment, sum of β over distinct labels and remaining allowance. -/
private def summary (w : List Letter) (r : Nat) : List (List Int) :=
  (entries w r).map fun a =>
    let k := a.chain
    let allowance := ∑ m ∈ used w k, beta r m
    [k.pieceId, k.first, k.last, (used w k).card, (doubled w k).card,
      multiplicity w k (key a), pay a, chainPay w k, allowance, allowance - chainPay w k]

/-- Entry slack, total β−α of the other distinct labels, sum of α over doubled labels. -/
private def terms (w : List Letter) (r : Nat) :=
  (entries w r).map fun a =>
    (beta r (key a) - pay a,
      ∑ m ∈ (used w a.chain).erase (key a), (beta r m - alpha r m),
      ∑ m ∈ doubled w a.chain, alpha r m)

private def rows (w : List Letter) := [1, 2, 3, 4, 5, 6].map (rowPay w)

private def windows (w : List Letter) :=
  ((scan w).take 3).map fun a => a.internal.map (·.size)

/-- The first label loses α if doubled at full entry. Compare that loss with the minimum
remainders of the next two phases, even if both of them were charged twice. -/
private def cover (w : List Letter) :=
  ((entries w 4).map fun a => alpha 4 (key a),
   (((scan w).drop 1).take 2).map fun a => beta 4 (key a) - 2 * alpha 4 (key a))

private def firstFiber (w : List Letter) (r : Nat) :=
  (entries w r).map fun a =>
    (∑ b ∈ fiber (row w r) (key a), pay b, beta r (key a))

-- No chains. A word with a cut can still have no returns.
example : rows [] = [0, 0, 0, 0, 0, 0] ∧ chains [] 4 = ∅ := by decide +kernel
example : (scan [0, 1, 2, 3, 4, 5, 6]) = [] := by decide +kernel
example : summary [0, 0, 0, 0, 0, 0, 1] 1 = [] ∧ rows [0, 0, 0, 0, 0, 0, 1] =
    [0, 0, 0, 0, 0, 0] := by decide +kernel

-- One return can exhaust its allowance. A seven-run entry need not do so at rank one.
example : summary [6, 5, 0, 1, 2, 3, 4, 0] 4 = [[0, 7, 7, 1, 0, 1, 3, 3, 3, 0]] := by
  decide +kernel
example : terms [6, 5, 0, 1, 2, 3, 4, 0] 4 = [(0, 0, 0)] := by decide +kernel
example : summary [6, 5, 4, 3, 2, 0, 1, 0] 1 = [[0, 7, 7, 1, 0, 1, 8, 8, 11, 3]] := by
  decide +kernel
example : terms [6, 5, 4, 3, 2, 0, 1, 0] 1 = [(3, 0, 0)] := by decide +kernel

-- Ranks one to three. Every first entry below receives β. Its next occurrence is paid α.
-- There are p different labels in p+1 returns. The minimum differences β−α are 10, 7, 4.
private def one : List Letter := [6, 5, 4, 3, 3, 2, 2, 0, 0, 1, 0, 1, 0]
private def two : List Letter := [6, 5, 4, 3, 3, 0, 0, 1, 2, 0, 1, 2, 0]
private def three : List Letter := [6, 5, 4, 0, 0, 1, 2, 3, 0, 1, 2, 3, 0]
example : summary one 1 = [[0, 7, 9, 2, 1, 2, 11, 13, 22, 9]] := by decide +kernel
example : summary two 2 = [[0, 7, 10, 3, 1, 2, 8, 11, 24, 13]] := by decide +kernel
example : summary three 3 = [[0, 7, 11, 4, 1, 2, 5, 9, 20, 11]] := by decide +kernel
example : terms one 1 = [(0, 10, 1)] := by decide +kernel
example : terms two 2 = [(0, 14, 1)] := by decide +kernel
example : terms three 3 = [(0, 12, 1)] := by decide +kernel
example : firstFiber one 1 = [(12, 11)] := by decide +kernel
example : firstFiber two 2 = [(9, 8)] := by decide +kernel
example : firstFiber three 3 = [(6, 5)] := by decide +kernel

-- Rank four. The first charge of gfabbcdeabcdeab has a different label from the sixth,
-- despite their common letter order. The second and seventh charges repeat the same label.
private def late : List Letter := [6, 5, 0, 1, 1, 2, 3, 4, 0, 1, 2, 3, 4, 0, 1]
example : summary late 4 = [[0, 7, 13, 6, 1, 1, 4, 10, 19, 9]] := by decide +kernel
example : terms late 4 = [(0, 10, 1)] := by decide +kernel
example : (scan late).map (fun a => multiplicity late a.chain (key a)) =
    [1, 2, 1, 1, 1, 1, 2] := by decide +kernel
example : let ks := (scan late).map key
          (ks[0]? == ks[5]?, (ks[0]?).map Mark.letters == (ks[5]?).map Mark.letters,
           ks[1]? == ks[6]?) = (false, true, true) := by decide +kernel

-- A doubled entry can exceed β at one label. Either of the two compensating phases may
-- have zero remainder. Both displayed pairs attain equality in the two-phase comparison.
private def zeroLeft : List Letter := [6, 5, 0, 1, 2, 3, 4, 4, 0, 0, 1, 2, 3, 4, 4, 0]
private def zeroRight : List Letter := [6, 5, 0, 1, 2, 3, 4, 0, 0, 1, 2, 3, 4, 0]
example : summary zeroLeft 4 = [[0, 7, 12, 5, 1, 2, 3, 10, 21, 11]] := by decide +kernel
example : summary zeroRight 4 = [[0, 7, 12, 5, 1, 2, 3, 9, 18, 9]] := by decide +kernel
example : firstFiber zeroLeft 4 = [(4, 3)] := by decide +kernel
example : terms zeroLeft 4 = [(0, 12, 1)] := by decide +kernel
example : terms zeroRight 4 = [(0, 10, 1)] := by decide +kernel
example : windows zeroLeft = [[1, 1, 1, 2], [1, 1, 2, 2], [1, 2, 2, 1]] := by decide +kernel
example : windows zeroRight = [[1, 1, 1, 1], [1, 1, 1, 2], [1, 1, 2, 1]] := by decide +kernel
example : cover zeroLeft = ([1], [0, 1]) := by decide +kernel
example : cover zeroRight = ([1], [1, 0]) := by decide +kernel

-- Rank four with a third coordinate of length two, and with all five labels doubled.
private def wide : List Letter := [6, 5, 0, 1, 2, 3, 3, 4, 0, 1, 2, 3, 3, 4, 0]
private def allFive : List Letter := [6, 5, 0, 1, 2, 3, 4, 0, 1, 2, 3, 4, 0, 1, 2, 3, 4]
example : cover wide = ([2], [2, 2]) := by decide +kernel
example : terms wide 4 = [(0, 10, 2)] := by decide +kernel
example : summary allFive 4 = [[0, 7, 16, 5, 5, 2, 3, 12, 15, 3]] := by decide +kernel
example : terms allFive 4 = [(0, 8, 5)] := by decide +kernel

-- The two chains of rank one are separated by a return of rank two.
private def mixed : List Letter := [0, 1, 0, 1, 0, 2, 2, 1, 2, 1, 2]
example : summary mixed 1 = [[0, 2, 4, 2, 1, 2, 1, 3, 22, 19],
    [0, 7, 9, 2, 1, 2, 3, 5, 22, 17]] := by decide +kernel
example : rows mixed = [8, 2, 0, 0, 0, 0] ∧ (chains mixed 1).card = 2 := by decide +kernel

-- A charge in the first piece, then a rank-four repeat after two deletions.
private def cutWord : List Letter :=
  [1, 2, 1, 6, 6, 6, 6, 6, 6, 5, 0, 1, 2, 3, 4, 0, 1, 2, 3, 4, 0]
example : (deleted cutWord).card = 2 ∧ (pieces cutWord).length = 2 := by decide +kernel
example : summary cutWord 4 = [[1, 7, 12, 5, 1, 2, 3, 8, 15, 7]] := by decide +kernel
example : (scan cutWord).map Charge.start = [0, 10, 11, 12, 13, 14, 15] := by decide +kernel
example : rows cutWord = [1, 0, 0, 8, 0, 0] := by decide +kernel

-- Extending the same allowance to ranks five and six fails in one scan.
private def five : List Letter := [6, 0, 1, 2, 3, 4, 5, 0, 1, 2, 3, 4, 5, 0, 1, 2, 3, 4, 5]
private def six : List Letter := [0, 1, 2, 3, 4, 5, 6, 0, 1, 2, 3, 4, 5, 6, 0]
example : summary five 5 = [[0, 7, 18, 6, 6, 2, 2, 13, 12, -1]] := by decide +kernel
example : terms five 5 = [(0, 5, 6)] := by decide +kernel
example : summary six 6 = [[0, 7, 14, 7, 1, 2, 1, 8, 7, -1]] := by decide +kernel
example : terms six 6 = [(0, 0, 1)] := by decide +kernel
