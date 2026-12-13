import ZiminF36.Spelling

/-- Write the executable Lean value, using the proved spelling convention. -/
def main (args : List String) : IO Unit := do
  let [path] := args | throw (IO.userError "expected one output path")
  IO.FS.writeFile path (String.mk (ZiminF36.witness.map ZiminF36.encodeLetter))
