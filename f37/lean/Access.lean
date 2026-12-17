import ZiminF37.Anchors

open ZiminF37

/-- Exercise the exported function on every real key supplied by a direct scan. -/
def main (args : List String) : IO Unit := do
  let [path] := args | throw (IO.userError "expected keys")
  let h ← IO.FS.Handle.mk path .read
  let mut count := 0
  repeat
    let row ← h.getLine
    if row.isEmpty then break
    let [s, n] := row.trim.splitOn " " | throw (IO.userError "bad row")
    let mut b : List Letter := []
    for c in s.toList.reverse do
      let x := c.toNat - 97
      if hx : x < 7 then
        b := ⟨x,hx⟩ :: b
      else throw (IO.userError "bad letter")
    unless some (anchor b) == n.toNat? do throw (IO.userError s)
    count := count + 1
  unless count == 1032687 do throw (IO.userError "wrong key count")
  IO.println count
