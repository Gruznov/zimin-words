import ZiminF37.L6.Payment

/-! Concrete controls for the two readings of physical chains of rank five.
Letters a,…,g are 0,…,6. Both scans start at the beginning of their own word. -/

open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L6

private def ids (w : List Letter) : List ChainId :=
  ((scan w).filter fun a => a.chain.rank == 5 && a.runId == a.chain.first).map Charge.chain

private def fragments (w : List Letter) :=
  (pieces w).map fun J => (pieceRuns w J).map (·.size)

private def location (a : Charge) := [a.pieceId, a.runId, a.start, a.finalPos]

/-- Number of returns, lengths of both incoming tails, bonuses, payments and their sum. -/
private def summary (w : List Letter) : List (List Int) :=
  (ids w).map fun k =>
    let j := opposite w k
    [countSteps k, (read w k 0).before.length, (read w.reverse j 0).before.length,
      entryBonus w k, entryBonus w.reverse j, chainPay w k, chainPay w.reverse j, pairPay w k]

/-- Compare 6Q, the bound in terms of c and both endpoint widths, and the shifted sum.
Keep the individual U terms and the endpoint term visible even when the inequality is strict. -/
private def budget (w : List Letter) :=
  (ids w).map fun k =>
    let us := (marksIn w k).map phaseWeight
    let cs := ((marksIn w k).map fun m => width m 2).sum
    let b := width (key (read w k 0)) 1
    let d := width (key (read w k (countSteps k - 1))) 3
    (us, endWeight w k, 6 * pairPay w k, 6 * (2 * cs + b + d), us.sum + endWeight w k)

-- Empty scan, a cut with no returns, and a return of rank six only.
example : ids [] = [] ∧ chains [] 5 = ∅ ∧ rowPay [] 5 = 0 := by decide +kernel
example : summary [0, 0, 0] = [] ∧ budget [0, 0, 0] = [] := by decide +kernel
example : let w : List Letter := [0, 1, 2, 3, 4, 5, 6, 0]
          (scan w).length = 1 ∧ ids w = [] ∧ ids w.reverse = [] := by decide +kernel

-- aaabcdefa. The cut is always 2+1 in scan order, so the endpoint of the same
-- physical piece has size one in the forward reading and two in the backward reading.
private def cutWord : List Letter := [0, 0, 0, 1, 2, 3, 4, 5, 0]
private def cutId : ChainId := ⟨1, 5, 6, 6⟩
example : fragments cutWord = [[2], [1, 1, 1, 1, 1, 1, 1]] ∧
    fragments cutWord.reverse = [[1, 1, 1, 1, 1, 1, 2], [1]] := by decide +kernel
example : ids cutWord = [cutId] ∧ ids cutWord.reverse = [⟨0, 5, 6, 6⟩] ∧
    opposite cutWord cutId = ⟨0, 5, 6, 6⟩ := by decide +kernel
example : let a := read cutWord cutId 0
          let b := mirrorCharge cutWord cutId a
          location a = [1, 6, 2, 8] ∧ location b = [0, 6, 0, 6] ∧
            (key a).spell = [0, 1, 2, 3, 4, 5, 0] ∧ (key b).spell = (key a).spell.reverse ∧
            mirrorCharge cutWord.reverse b.chain b = a := by decide +kernel
example : summary cutWord = [[1, 6, 6, 0, 0, 1, 1, 2]] := by decide +kernel
example : budget cutWord = [([12], 12, 12, 24, 24)] := by decide +kernel

-- abcdefaaabccdefa has a return on each side of the triple. The two widths
-- adjacent to the cut change, but the doubled letter 'c' survives reflection.
private def bothSides : List Letter := [0, 1, 2, 3, 4, 5, 0, 0, 0, 1, 2, 2, 3, 4, 5, 0]
example : (scan bothSides).map location = [[0, 6, 0, 6], [1, 6, 8, 15]] ∧
    (scan bothSides.reverse).map location = [[0, 6, 0, 7], [1, 6, 9, 15]] := by decide +kernel
example : (ids bothSides).map (opposite bothSides) = (ids bothSides.reverse).reverse ∧
    ((scan bothSides).map key).reverse.map reflectMark = (scan bothSides.reverse).map key := by
  decide +kernel
example : budget bothSides = [([12], 12, 12, 24, 24), ([15], 15, 12, 30, 30)] := by
  decide +kernel

-- gabcdefa and gabcdefag. One and two full entries respectively.
private def oneFull : List Letter := [6, 0, 1, 2, 3, 4, 5, 0]
private def twoFull : List Letter := [6, 0, 1, 2, 3, 4, 5, 0, 6]
example : ids oneFull = [⟨0, 5, 7, 7⟩] ∧ ids oneFull.reverse = [⟨0, 5, 6, 6⟩] := by
  decide +kernel
example : summary oneFull = [[1, 7, 6, 1, 0, 2, 1, 3]] ∧
    summary oneFull.reverse = [[1, 6, 7, 0, 1, 1, 2, 3]] := by decide +kernel
example : budget oneFull = [([12], 12, 18, 24, 24)] := by decide +kernel
example : summary twoFull = [[1, 7, 7, 1, 1, 2, 2, 4]] := by decide +kernel
example : budget twoFull = [([12], 12, 24, 24, 24)] := by decide +kernel

-- gabccdefag and gabccddeefag. Even two full entries may have unequal bonuses.
-- With b = c = d = 2 a single phase attains the endpoint bound 24.
private def unequal : List Letter := [6, 0, 1, 2, 2, 3, 4, 5, 0, 6]
private def tight : List Letter := [6, 0, 1, 2, 2, 3, 3, 4, 4, 5, 0, 6]
example : summary unequal = [[1, 7, 7, 2, 1, 3, 2, 5]] := by decide +kernel
example : budget unequal = [([15], 15, 30, 30, 30)] := by decide +kernel
example : summary tight = [[1, 7, 7, 2, 2, 4, 4, 8]] := by decide +kernel
example : budget tight = [([24], 24, 48, 48, 48)] := by decide +kernel

-- gabccddeefabg. The opposite entry reads d₂ = 1, whereas b₁ = d₁ = 2.
private def two : List Letter := [6, 0, 1, 2, 2, 3, 3, 4, 4, 5, 0, 1, 6]
private def twoId : ChainId := ⟨0, 5, 7, 8⟩
example : ids two = [twoId] ∧ ids two.reverse = [opposite two twoId] ∧
    opposite two.reverse (opposite two twoId) = twoId := by decide +kernel
example : (charges two twoId).map (fun a => a.internal.map (·.size)) =
    [[1, 2, 2, 2, 1], [2, 2, 2, 1, 1]] := by decide +kernel
example : ((charges two twoId).map (mirrorCharge two twoId)).map Charge.runId = [8, 7] ∧
    marksIn two.reverse (opposite two twoId) = (marksIn two twoId).reverse.map reflectMark := by
  decide +kernel
example : summary two = [[2, 7, 7, 2, 1, 6, 5, 11]] := by decide +kernel
example : budget two = [([24, 21], 21, 66, 66, 66)] ∧
    budget two.reverse = [([21, 24], 21, 66, 66, 66)] := by decide +kernel

-- gaabbccdeffaabbccg. The individual payments differ but each reading pays six.
private def three : List Letter := [6, 0, 0, 1, 1, 2, 2, 3, 4, 5, 5, 0, 0, 1, 1, 2, 2, 6]
example : (scan three).map pay = [3, 1, 2] ∧ (scan three.reverse).map pay = [4, 1, 1] := by
  decide +kernel
example : summary three = [[3, 7, 7, 2, 2, 6, 6, 12]] := by decide +kernel
example : budget three = [([15, 15, 21], 21, 72, 72, 72)] := by decide +kernel

-- abcdefabcdefa. The first mark occurs twice, and both occurrences contribute U.
private def repeated : List Letter := [0, 1, 2, 3, 4, 5, 0, 1, 2, 3, 4, 5, 0]
example : let k : ChainId := ⟨0, 5, 6, 12⟩
          (used repeated k).card = 6 ∧ (members repeated k).card = 7 ∧
            (∑ m ∈ used repeated k, phaseWeight m) = 72 ∧
            ((marksIn repeated k).map phaseWeight).sum = 84 := by decide +kernel
example : budget repeated = [([12, 12, 12, 12, 12, 12, 12], 12, 84, 96, 96)] := by
  decide +kernel

-- abcdefagbcdefgb. Two maximal chains in one piece change order and exchange
-- full entries. The paired sum is the sum of the two rank-five rows.
private def mixed : List Letter := [0, 1, 2, 3, 4, 5, 0, 6, 1, 2, 3, 4, 5, 6, 1]
example : ids mixed = [⟨0, 5, 6, 6⟩, ⟨0, 5, 13, 14⟩] ∧
    (ids mixed).map (opposite mixed) = [⟨0, 5, 14, 14⟩, ⟨0, 5, 6, 7⟩] ∧
    (ids mixed).map (opposite mixed) = (ids mixed.reverse).reverse := by decide +kernel
example : summary mixed = [[1, 6, 7, 0, 1, 1, 2, 3], [2, 7, 6, 1, 0, 3, 2, 5]] := by
  decide +kernel
example : (∑ k ∈ chains mixed 5, pairPay mixed k) = 8 ∧
    (∑ k ∈ chains mixed 5, pairPay mixed k) = rowPay mixed 5 + rowPay mixed.reverse 5 := by
  decide +kernel
