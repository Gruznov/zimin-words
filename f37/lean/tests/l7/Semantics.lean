import ZiminF37.L7.Table

/-! Concrete checks of the rank-five budget on the actual scan.
Letters a,…,g are 0,…,6. All payments and budgets below are exact. -/
open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L6 ZiminF37.L7

-- The leading bit encodes the first width. The table is directional.
example : L7.index 1 1 1 1 1 = 0 ∧ L7.index 2 2 2 2 2 = 31 := by decide +kernel
example : L7.index 1 1 1 2 2 = 3 ∧ L7.index 2 2 1 1 1 = 24 := by decide +kernel
example : (List.range 5).map (digit 19 5) = [2,1,1,2,2] := by decide +kernel
example : G 1 1 1 2 2 = 7 ∧ G 2 2 1 1 1 = 3 := by decide +kernel
example : (List.range 32).map payment =
    [27,27,33,37,39,39,46,46,33,34,39,41,46,46,52,52,
     27,27,34,35,39,39,46,46,33,34,40,40,45,46,52,52] := by decide +kernel
example : values.sum = 120 ∧ ((List.range 32).map payment).sum = 1272 := by decide +kernel

-- Omit coordinate j, then take the following five coordinates cyclically.
-- For 011000 the six projections have weights 3, 3, 3, 7, 4, 4.
example : (List.range 8).map (vertex 24) = [1,2,2,1,1,1,1,2] := by decide +kernel
example : (List.range 6).map (projection 24) = [3,3,3,7,4,4] := by decide +kernel
example : ((List.range 6).map (projection 24)).sum =
    6 * (vertex 24 1 + vertex 24 2) := by decide +kernel
example : ((List.range 6).map (projection 33)).sum =
    6 * (vertex 33 5 + vertex 33 0) := by decide +kernel
example : ((List.range 6).map (projection 0)).sum = 18 ∧
    ((List.range 6).map (projection 63)).sum = 24 := by decide +kernel

private def allowance (w : List Letter) (k : ChainId) : Int :=
  ∑ m ∈ used w k, budget m

-- No returns, then a single mark after a triple cut. Its premium is 7 in
-- forward order and 3 in reverse order although the central width is fixed.
example : (∑ k ∈ chains [] 5, allowance [] k) = 0 := by decide +kernel

private def cut : List Letter := [0,0,0,1,2,3,4,4,5,5,0]
private def ck : ChainId := ⟨1,5,6,6⟩
example : ck ∈ chains cut 5 ∧ opposite cut ck = ⟨0,5,6,6⟩ := by decide +kernel
example : (marksIn cut ck).map premium = [7] ∧
    (marksIn cut.reverse (opposite cut ck)).map premium = [3] := by decide +kernel
example : endWeight cut ck = 15 ∧ (marksIn cut ck).map phaseWeight = [15] := by decide +kernel
example : 6 * pairPay cut ck = 12 ∧ allowance cut ck = 37 ∧
    allowance cut.reverse (opposite cut ck) = 33 := by decide +kernel

-- Eight returns, seven labels. The first is single and the second repeats.
private def mixed : List Letter := [6,0,1,1,2,3,4,5,0,1,2,3,4,5,0,1,6]
private def mk : ChainId := ⟨0,5,7,14⟩
example : mk ∈ chains mixed 5 ∧ (used mixed mk).card = 7 := by decide +kernel
example : multiplicity mixed mk (key (read mixed mk 0)) = 1 ∧
    multiplicity mixed mk (key (read mixed mk 1)) = 2 := by decide +kernel
example : (∑ m ∈ used mixed mk, premium m) = 21 ∧
    (∑ m ∈ used mixed mk, (2 - multiplicity mixed mk m) * phaseWeight m) = 72 := by decide +kernel
example : 6 * pairPay mixed mk = 108 ∧ allowance mixed mk = 189 := by decide +kernel

-- The L5 counterexample to a one-sided estimate is covered by the paired budget.
private def old : List Letter := [6,0,1,2,3,4,5,0,1,2,3,4,5,0,1,2,3,4,5]
private def dk : ChainId := ⟨0,5,7,18⟩
example : dk ∈ chains old 5 ∧ chainPay old dk = 13 ∧
    (∑ m ∈ used old dk, beta 5 m) = 12 := by decide +kernel
example : 6 * pairPay old dk = 150 ∧ allowance old dk = 162 := by decide +kernel

-- g(abccddef)^3g has two full entries and six doubled labels.
-- A constant premium of three would give 210, strictly below 216.
private def tight : List Letter := [6,0,1,2,2,3,3,4,5,0,1,2,2,3,3,4,5,0,1,2,2,3,3,4,5,6]
example : dk ∈ chains tight 5 ∧ (used tight dk).card = 6 ∧
    (members tight dk).card = 12 := by decide +kernel
example : ∀ m ∈ used tight dk, multiplicity tight dk m = 2 := by decide +kernel
example : (marksIn tight dk).map premium = [4,3,3,3,7,4,4,3,3,3,7,4] := by decide +kernel
example : (marksIn tight dk).map phaseWeight =
    [21,15,12,12,15,21,21,15,12,12,15,21] := by decide +kernel
example : endWeight tight dk = 24 ∧ (∑ m ∈ used tight dk, premium m) = 24 := by decide +kernel
example : (∑ m ∈ used tight dk, (2 * phaseWeight m + 3)) = 210 := by decide +kernel
example : 6 * pairPay tight dk = 216 ∧ allowance tight dk = 216 := by decide +kernel

-- A nonfree word: N = 14 = 2F alone does not force double use of each mark.
private def over : List Letter := [0,1,1,2,3,4,5,0,1,2,3,4,5,0,1,2,3,4,5,0,1]
private def ok : ChainId := ⟨0,5,6,19⟩
example : ok ∈ chains over 5 ∧ (used over ok).card = 7 ∧ (members over ok).card = 14 := by
  decide +kernel
example : multiplicity over ok (key (read over ok 0)) = 1 ∧
    multiplicity over ok (key (read over ok 1)) = 3 := by decide +kernel

-- The global count uses ordered sextuples. The scale of six is removed once.
example : (7 * 6 * 5 * 4 * 3 * 2 : Int) = 5040 ∧ 5040 * (1272 : Int) = 6 * 1068480 := by
  decide +kernel
example : (2 * (126 + 966 + 7560 + 43680 + 181440 + 967680) + 1068480 : Int) =
    2 * 1735692 := by decide +kernel
