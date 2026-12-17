import ZiminF37.Spelling
import ZiminF37.Anchors

open ZiminF37

/-- Diagnostic only. Read both interpretations and all real table entries. -/
def main (args : List String) : IO Unit := do
  let [dir] := args | throw (IO.userError "expected output directory")
  IO.FS.writeFile (dir ++ "/letters") (String.mk (witness.map encodeLetter))
  IO.FS.writeFile (dir ++ "/chars") source
  let mut out := ByteArray.empty
  for (t,n) in [(seeds,8192), (positions,43029)] do
    for j in [:n] do
      let mut v := 0
      for k in [:32] do
        v := v + (t.get (32*j+k) <<< (21*k))
      for _ in [:84] do
        out := out.push v.toUInt8
        v := v >>> 8
  IO.FS.writeBinFile (dir ++ "/table.pages") out
