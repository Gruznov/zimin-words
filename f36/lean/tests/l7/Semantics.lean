import ZiminF36.L7.Final

/-! Executable controls of the L7 paired budget over six letters. Letters are `a,…,f = 0,…,5`.
Every value is evaluated by the kernel from the functions used in the theorems (`scan`, `chains`,
`members`, `used`, `multiplicity`, `pay`, `pairPay`, `entryBonus`, `opposite`, `read`, `marksIn`,
`pairBudget`, `beta`, `rowPay`, `H`) on the word and on its reversal. The expected values were
computed independently by `tools/l7-crosscheck/model.py`. -/

open ZiminF36 ZiminF36.L3 ZiminF36.L4 ZiminF36.L6 ZiminF36.L7

/-- The maximal chains of rank four, in scan order. -/
private def chainList (w : List Letter) : List ChainId :=
  ((scan w).map (·.chain)).dedup.filter (·.rank == 4)

/-- Per rank-four chain: `Q`, `F`, returns, `Σ mult`, `u`, `v`, `Σ B`, `5Q`, budget, remainder. -/
private def budgets (w : List Letter) : List (List Int) :=
  (chainList w).map fun k =>
    [pairPay w k, (used w k).card, countSteps k, ∑ m ∈ used w k, multiplicity w k m,
      entryBonus w k, entryBonus w.reverse (opposite w k), ∑ m ∈ used w k, beta 4 m,
      5 * pairPay w k, ∑ m ∈ used w k, pairBudget m, (∑ m ∈ used w k, pairBudget m) - 5 * pairPay w k]

/-- Per rank-four chain: the multiplicity of the label of each return, in order. -/
private def mults (w : List Letter) : List (List Int) :=
  (chainList w).map fun k => (marksIn w k).map (multiplicity w k)

/-- The chain list is the set `chains w 4`, every chain respects its budget, and the remainder is
the sum of the exact parts: `Σ (10 B + 4) − 5 (Σ mult·B + u + v)`. -/
private def checks (w : List Letter) : Bool :=
  decide ((chainList w).toFinset = chains w 4) &&
  (chainList w).all (fun k => decide (5 * pairPay w k ≤ ∑ m ∈ used w k, pairBudget m)) &&
  (chainList w).all (fun k => decide (pairPay w k =
    (∑ m ∈ used w k, multiplicity w k m * beta 4 m) + entryBonus w k + entryBonus w.reverse (opposite w k))) &&
  decide (rowPay w 4 + rowPay w.reverse 4 = ((chainList w).map (pairPay w)).sum)

/-- Word totals: `P₄ + P₄'`, `5(P₄ + P₄')`, `H(w)`, `H(w.reverse)`, `2|w| + H + H'`. -/
private def totals (w : List Letter) : List Int :=
  [rowPay w 4 + rowPay w.reverse 4, 5 * (rowPay w 4 + rowPay w.reverse 4), H w, H w.reverse,
    2 * (w.length : Int) + H w + H w.reverse]

/-- Exactly two chains of rank four, with disjoint sets of used labels. -/
private def disjointPair (w : List Letter) : Bool :=
  match chainList w with
  | [k, l] => decide (Disjoint (used w k) (used w l))
  | _ => false

private def fabcdeaf : List Letter := [5, 0, 1, 2, 3, 4, 0, 5]
private def fabcddeabf : List Letter := [5, 0, 1, 2, 3, 3, 4, 0, 1, 5]
private def fabccdeeaabcf : List Letter := [5, 0, 1, 2, 2, 3, 4, 4, 0, 0, 1, 2, 5]
private def abcdeabcdea : List Letter := [0, 1, 2, 3, 4, 0, 1, 2, 3, 4, 0]
private def fabcdeabcdeabcdef : List Letter := [5, 0, 1, 2, 3, 4, 0, 1, 2, 3, 4, 0, 1, 2, 3, 4, 5]
private def fabccdeabccdeabccdef : List Letter :=
  [5, 0, 1, 2, 2, 3, 4, 0, 1, 2, 2, 3, 4, 0, 1, 2, 2, 3, 4, 5]
private def faabbcc : List Letter :=
  [5, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]
private def abccdeaaafbcdef : List Letter := [0, 1, 2, 2, 3, 4, 0, 0, 0, 5, 1, 2, 3, 4, 5]
private def abbcdeabcdeab : List Letter := [0, 1, 1, 2, 3, 4, 0, 1, 2, 3, 4, 0, 1]
private def dbcfadec : List Letter := [3, 1, 2, 5, 0, 3, 4, 2]

/-! ### 1. One return, one label, both bonuses 1: remainder 4 -/

example : budgets fabcdeaf = [[4, 1, 1, 1, 1, 1, 2, 20, 24, 4]] := by decide +kernel
example : mults fabcdeaf = [[1]] := by decide +kernel

/-! ### 2. Two returns, two labels; the reverse bonus is `c(last)` -/

example : budgets fabcddeabf = [[8, 2, 2, 2, 1, 1, 6, 40, 68, 28]] := by decide +kernel
example : mults fabcddeabf = [[1, 1]] := by decide +kernel

/-! ### 3. Three distinct returns, both bonuses 2 -/

example : budgets fabccdeeaabcf = [[14, 3, 3, 3, 2, 2, 10, 70, 112, 42]] := by decide +kernel
example : mults fabccdeeaabcf = [[1, 1, 1]] := by decide +kernel

/-! ### 4. Six returns, five labels, the first one doubled, no bonuses -/

example : budgets abcdeabcdea = [[12, 5, 6, 6, 0, 0, 10, 60, 120, 60]] := by decide +kernel
example : mults abcdeabcdea = [[2, 1, 1, 1, 1, 2]] := by decide +kernel

/-! ### 5. Ten returns, five labels all doubled, both bonuses 1: remainder 10 -/

example : budgets fabcdeabcdeabcdef = [[22, 5, 10, 10, 1, 1, 10, 110, 120, 10]] := by decide +kernel
example : mults fabcdeabcdeabcdef = [[2, 2, 2, 2, 2, 2, 2, 2, 2, 2]] := by decide +kernel

/-! ### 6. Equality: `f (abccde)³ f`, Q = 28, `5Q = 140 = Σ (10 B + 4)` -/

example : budgets fabccdeabccdeabccdef = [[28, 5, 10, 10, 2, 2, 12, 140, 140, 0]] := by decide +kernel
example : mults fabccdeabccdeabccdef = [[2, 2, 2, 2, 2, 2, 2, 2, 2, 2]] := by decide +kernel
-- Both entry tails have six runs; forward and reverse payments are 14 each.
example : (chainList fabccdeabccdeabccdef).map (fun k =>
    [((read fabccdeabccdeabccdef k 0).before.length : Int),
      (read fabccdeabccdeabccdef.reverse (opposite fabccdeabccdeabccdef k) 0).before.length,
      chainPay fabccdeabccdeabccdef k,
      chainPay fabccdeabccdeabccdef.reverse (opposite fabccdeabccdeabccdef k)]) = [[6, 6, 14, 14]] := by
  decide +kernel

/-! ### 7. Equality: `f (aabbccddee)³ f`, Q = 44, `5Q = 220 = Σ (10 B + 4)` -/

example : budgets faabbcc = [[44, 5, 10, 10, 2, 2, 20, 220, 220, 0]] := by decide +kernel
example : (chainList faabbcc).map (fun k =>
    [chainPay faabbcc k, chainPay faabbcc.reverse (opposite faabbcc k)]) = [[22, 22]] := by
  decide +kernel

/-! ### 8. Two pieces with different chains: summation without double use of labels -/

example : budgets abccdeaaafbcdef = [[3, 1, 1, 1, 0, 0, 3, 15, 34, 19], [3, 1, 1, 1, 1, 0, 2, 15, 24, 9]] := by
  decide +kernel
example : totals abccdeaaafbcdef = [6, 30, 84, 84, 198] := by decide +kernel
-- The labels of the two chains are disjoint.
example : disjointPair abccdeaaafbcdef = true := by decide +kernel

/-! ### Further cases -/

-- A late repeat: the first label is single, a later label is doubled; F = 6.
example : budgets abbcdeabcdeab = [[14, 6, 7, 7, 0, 0, 12, 70, 144, 74]] := by decide +kernel
example : mults abbcdeabcdeab = [[1, 2, 1, 1, 1, 1, 2]] := by decide +kernel
-- Two chains of one piece.
example : budgets dbcfadec = [[3, 1, 1, 1, 0, 1, 2, 15, 24, 9], [3, 1, 1, 1, 1, 0, 2, 15, 24, 9]] := by
  decide +kernel
-- The empty word, a word with rank-two chains only, an alphabet of three letters.
example : budgets [] = [] ∧ totals [] = [0, 0, 96, 96, 192] := by decide +kernel
example : budgets [0, 1, 2, 0, 1, 2] = [] ∧ rowPay [0, 1, 2, 0, 1, 2] 4 = 0 := by decide +kernel
example : budgets [0, 1, 2, 0, 1, 2, 0, 1] = [] := by decide +kernel

/-! ### Structural checks on every control word -/

example : [fabcdeaf, fabcddeabf, fabccdeeaabcf, abcdeabcdea, fabcdeabcdeabcdef, fabccdeabccdeabccdef,
    faabbcc, abccdeaaafbcdef, abbcdeabcdeab, dbcfadec, [], [0, 1, 2, 0, 1, 2]].all checks = true := by
  decide +kernel
