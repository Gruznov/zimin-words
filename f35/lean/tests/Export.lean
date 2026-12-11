import ZiminF35.Data

/-- Write exactly the letters recovered from the elaborated Fin 5 witness. -/
def main : IO Unit := do
  let out ← IO.getStdout
  out.putStr (String.mk (ZiminF35.witness.map ZiminF35.encodeLetter))
