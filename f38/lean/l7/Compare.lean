import ZiminF38.L7.Final
open ZiminF38 ZiminF38.L3 ZiminF38.L4 ZiminF38.L5 ZiminF38.L6 ZiminF38.L7

def readLetter (c : Char) : Option Letter :=
  if c.toNat < 'a'.toNat then none else
    let i := c.toNat - 'a'.toNat
    if h : i < 8 then some ⟨i, h⟩ else none

example : readLetter 'A' = none ∧ readLetter '0' = none ∧ readLetter ' ' = none ∧
    readLetter 'i' = none ∧ readLetter 'a' = some 0 ∧ readLetter 'h' = some 7 := by decide +kernel

def rotated (a : Letter) : Names where
  toFun i := ⟨(a.val + i.val) % 8, Nat.mod_lt _ (by decide)⟩
  inj' := by
    intro i j e
    have eq := congrArg Fin.val e
    change (a.val + i.val) % 8 = (a.val + j.val) % 8 at eq
    exact Fin.ext (by omega)

def renderLabel (a : Letter) (v : Fin 64) : String :=
  let m := toMark (r := 6) (rotated a, bits v)
  String.intercalate "|" ["M", toString a.val, toString v.val, String.mk (m.spell.map encodeLetter),
    toString (index (bits v)).val, toString (code (width m)), toString (beta 6 m),
    toString (premium m), toString (chargeBudget m)]

def renderWord (w : List Letter) : String :=
  let ks := chains w 6
  let row6 := row w 6
  let us := row6.image key
  let rows := (List.range 7).map fun i => rowPay w (i+1)
  String.intercalate "|" ["W", String.mk (w.map encodeLetter), toString (H w),
    String.intercalate "," (rows.map toString), toString row6.card, toString ks.card,
    toString (∑ k ∈ ks, (used w k).card), toString us.card,
    toString (∑ k ∈ ks, chainPay w k), toString (∑ k ∈ ks, ∑ m ∈ used w k, chargeBudget m),
    toString (∑ m ∈ us, chargeBudget m), toString (∑ x ∈ row6, chargeBudget (key x))]

def main : IO Unit := do
  for a in List.finRange 8 do
    for v in List.finRange 64 do
      IO.println (renderLabel a v)
  for line in (← IO.FS.lines "tmp/words") do
    let some w := line.toList.mapM readLetter | throw (IO.userError "outside alphabet")
    IO.println (renderWord w)
