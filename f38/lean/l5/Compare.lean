import ZiminF38.L5.Final

/-! Compare full word traces. Check the lower bound *before* Nat subtraction. -/
open ZiminF38 ZiminF38.L3 ZiminF38.L4 ZiminF38.L5

def decode (c : Char) : Option Letter :=
  if c.toNat < 'a'.toNat then none else
    let i := c.toNat - 'a'.toNat
    if h : i < 8 then some ⟨i, h⟩ else none

example : decode 'A' = none ∧ decode '0' = none ∧ decode ' ' = none ∧ decode 'i' = none ∧
    decode 'a' = some 0 ∧ decode 'h' = some 7 := by decide +kernel

def renderCharge (w : List Letter) (a : Charge) : String :=
  let k := a.chain
  let m := key a
  String.intercalate "," [toString k.pieceId, toString a.runId, toString k.rank,
    toString k.first, toString k.last, String.mk (m.spell.map encodeLetter),
    toString (pay w a), toString (alpha k.rank m), toString (beta k.rank m),
    toString (allowance a), toString (multiplicity w k m)]

def renderChain (w : List Letter) (a : Charge) : String :=
  let k := a.chain
  let u := used w k
  let f := members w k
  String.intercalate "," [toString f.card, toString u.card, toString (doubled w k).card,
    toString (chainPay w k), toString (∑ x ∈ f, allowance x),
    toString (∑ m ∈ u, beta k.rank m), toString (∑ m ∈ u, alpha k.rank m)]

def render (w : List Letter) : String :=
  let xs := scan w
  let rows := (List.range 7).map fun i => rowPay w (i+1)
  String.intercalate "|" [String.mk (w.map encodeLetter), toString (H w),
    String.intercalate "," (rows.map toString),
    String.intercalate "/" (xs.map (renderCharge w)),
    String.intercalate "/" ((xs.filter fun a => a.runId == a.chain.first).map (renderChain w))]

def main : IO Unit := do
  for line in (← IO.FS.lines "tmp/words") do
    let some word := line.toList.mapM decode | throw (IO.userError "outside alphabet")
    IO.println (render word)
