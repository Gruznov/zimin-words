import ZiminF38.L6.Final

/-! Compare full word traces. Check the lower bound *before* Nat subtraction. -/
open ZiminF38 ZiminF38.L3 ZiminF38.L4 ZiminF38.L5 ZiminF38.L6

def readLetter (c : Char) : Option Letter :=
  if c.toNat < 'a'.toNat then none else
    let i := c.toNat - 'a'.toNat
    if h : i < 8 then some ⟨i, h⟩ else none

example : readLetter 'A' = none ∧ readLetter '0' = none ∧ readLetter ' ' = none ∧ readLetter 'i' = none ∧
    readLetter 'a' = some 0 ∧ readLetter 'h' = some 7 := by decide +kernel

def visit (w : List Letter) (a : Charge) : String :=
  let m := key a
  let k := a.chain
  let extra := if k.rank = 6 then [toString (code (width m)), toString (B m),
    toString (C m), toString (premium m)] else []
  String.intercalate "," ([toString a.pieceId, toString a.runId, toString k.rank,
    toString k.first, toString k.last, String.mk (m.spell.map encodeLetter),
    toString (pay w a), toString (allowance a), toString (multiplicity w k m)] ++ extra)

def summary (w : List Letter) (a : Charge) : String :=
  let k := a.chain
  let u := used w k
  let f := members w k
  let extra := if k.rank = 6 then [toString (∑ m ∈ u, premium m),
    toString (∑ m ∈ u, chargeBudget m)] else []
  String.intercalate "," ([toString f.card, toString u.card, toString (doubled w k).card,
    toString (chainPay w k), toString (∑ x ∈ f, allowance x),
    toString (∑ m ∈ u, beta k.rank m)] ++ extra)

def main : IO Unit := do
  for i in [:64] do
    let e := ZiminF38.L6.decode i
    IO.println s!"E|{i}|{code e}|{G i}|{14 * firstPrice 6 e + G i}"
  for v in [:128] do
    let u := vertex v
    for i in [:7] do
      IO.println s!"V|{v}|{i}|{code (projection u i)}|{edge u i}|{incident u}|{14 * triple u i}"
  for line in (← IO.FS.lines "tmp/words") do
    let some w := line.toList.mapM readLetter | throw (IO.userError "outside alphabet")
    let xs := scan w
    IO.println (String.intercalate "|" ["W", String.mk (w.map encodeLetter),
      String.intercalate "/" (xs.map (visit w)),
      String.intercalate "/" ((xs.filter fun a => a.runId == a.chain.first).map (summary w))])
