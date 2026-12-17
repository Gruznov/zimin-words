import ZiminF37.L4.Prices
import ZiminF37.CheckFree
import Lean.Data.Json

/-!
Test probe outside the proof closure. Realize each possible incoming tail of
one- and two-letter runs, up to renaming its distinct letters, by a word.
Append either a fresh letter (if available) or an earlier, non-final letter.
Read the last step and all charges back from the actual scan. The independent
price table and the check of coverage live only in payments.py.
-/
namespace ZiminF37.L4.PaymentTest

open L3
open Lean (Json toJson)

private def runOf (i n : Nat) : List Letter :=
  List.replicate n ⟨i % 7, Nat.mod_lt _ (by decide)⟩

private def report (w : List Letter) : IO Unit := do
  let some s := (steps (runsFrom 0 w)).getLast?
    | throw (IO.userError "missing step")
  let kind := match s.transition with
    | .first => "first"
    | .newLetter => "new"
    | .ret .. => "return"
  let after := afterState s
  let charges := L3.scan w
  let row := Json.arr #[
    toJson (w.map Fin.val), toJson (checkFree w), toJson kind, toJson s.rank,
    toJson (s.before.map fun r => r.size), toJson (after.map fun r => r.size),
    toJson (phi s.before), toJson (phi after), toJson (net s), toJson (slack s),
    toJson (charges.map pay), toJson ((List.range 6).map fun i => rowPay w (i + 1)),
    toJson (totalPay w), toJson (H w),
    toJson (charges.map fun a => [alpha a.internal.length (key a), beta a.internal.length (key a)])]
  IO.println ("L4_PAYMENT " ++ row.compress)

private def emit : IO Unit := do
  for k in [:8] do
    for mask in [:2^k] do
      let old := (List.range k).flatMap fun j => runOf j (1 + mask / 2^j % 2)
      for t in [1, 2] do
        if k < 7 then report (old ++ runOf k t)
        for r in [1:k] do
          report (old ++ runOf (k - 1 - r) t)

#eval emit

end ZiminF37.L4.PaymentTest
