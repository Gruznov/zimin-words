import ZiminF38.L4.Final

/-! Compare full word traces. Check the lower bound *before* Nat subtraction. -/
open ZiminF38 ZiminF38.L3 ZiminF38.L4

def decode (c : Char) : Option Letter :=
  if c.toNat < 'a'.toNat then none else
    let i := c.toNat - 'a'.toNat
    if h : i < 8 then some ⟨i, h⟩ else none

example : decode 'A' = none ∧ decode '0' = none ∧ decode ' ' = none ∧ decode 'i' = none ∧
    decode 'a' = some 0 ∧ decode 'h' = some 7 := by decide +kernel

def renderCharge (w : List Letter) (a : Charge) : String :=
  let v := sizes a.internal
  String.intercalate "," [toString a.pieceId, toString a.runId,
    String.mk (a.label.map encodeLetter), toString a.before.length,
    toString (closingSize w a.pieceId a.runId), toString (pay w a),
    toString (alpha3 v), toString (beta3 v), toString (allowance a)]

def render (w : List Letter) : String :=
  let losses := [deletionLoss w, pieceLoss w, finalLoss w, slackLoss w]
  let rows := (List.range 7).map fun i => rowPay w (i+1)
  String.intercalate "|" [String.mk (w.map encodeLetter),
    String.intercalate "," (losses.map toString), String.intercalate "," (rows.map toString),
    String.intercalate "/" ((scan w).map (renderCharge w))]

def main : IO Unit := do
  for line in (← IO.FS.lines "tmp/words") do
    let some word := line.toList.mapM decode | throw (IO.userError "outside alphabet")
    IO.println (render word)
