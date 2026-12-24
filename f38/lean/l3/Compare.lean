import ZiminF38.L3.Final

/-! Executable differential tests. No values are imported by the theorem. -/
open ZiminF38 ZiminF38.L3

def renderCharge (a : Charge) : String :=
  let ids := [a.pieceId, a.runId, a.start, a.finalPos, a.before.length,
    a.internal.length, a.chain.first, a.chain.last]
  let widths := String.join (a.internal.map (fun r => toString r.size))
  String.intercalate "," (ids.map toString ++ [widths, String.mk (a.label.map encodeLetter)])

def render (w : List Letter) : String :=
  let parts := (pieces w).map (fun j => s!"{j.start}-{j.size}")
  let erase := (List.range w.length).filter (fun i => i ∈ deleted w)
  String.intercalate "|" [String.mk (w.map encodeLetter), String.intercalate "," parts,
    String.intercalate "," (erase.map toString), String.intercalate "/" ((scan w).map renderCharge)]

def main : IO Unit := do
  for line in (← IO.FS.lines "tmp/words") do
    let word ← line.toList.mapM fun c => do
      let i := c.toNat - 'a'.toNat
      if h : i < 8 then pure (⟨i,h⟩ : Letter)
      else throw (IO.userError "outside alphabet")
    IO.println (render word)
