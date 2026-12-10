import ZiminF34.Data

/-- Write exactly the letters recovered from the elaborated Fin 4 witness. -/
def main : IO Unit := do
  let out ← IO.getStdout
  out.putStr (String.mk (ZiminF34.witness.map ZiminF34.encodeLetter))
