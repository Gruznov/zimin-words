import ZiminF38.L4.Final

/-! Check the exact kernel type and reject shifts of all three parts of the length bound. -/
open ZiminF38 ZiminF38.L4

def expected := ∀ w : List (Fin 8), Free 3 w → LengthBalance w
def extra := ∀ w : List (Fin 8), Free 3 w → w ≠ [] → LengthBalance w
def smaller := ∀ w : List (Fin 7), Free 3 w → LengthBalance (w.map Fin.castSucc)
def weaker := ∀ w : List (Fin 8), Free 2 w → LengthBalance w
def noFree := ∀ w : List (Fin 8), LengthBalance w
def rowsGoal (c k : Int) := ∀ w : List (Fin 8), Free 3 w →
  k * (w.length : Int) ≤ c + rowPay w 1 + rowPay w 2 + rowPay w 3 +
    rowPay w 4 + rowPay w 5 + rowPay w 6 + rowPay w 7
def correct := rowsGoal 480 3
def wrongScale := rowsGoal 480 1
def wrongConstant := rowsGoal 479 3
def missingRow := ∀ w : List (Fin 8), Free 3 w →
  3 * (w.length : Int) ≤ 480 + rowPay w 1 + rowPay w 2 + rowPay w 3 +
    rowPay w 4 + rowPay w 5 + rowPay w 6

set_option maxHeartbeats 2000000
open Lean Elab Command Meta in
run_cmd do
  let check (act ref : Name) (goal : Bool) : CommandElabM Unit := do
    let x := (← getConstInfo act).type
    let some y := (← getConstInfo ref).value? | throwError "expected a definition"
    let ok ← liftTermElabM do Meta.isDefEq x y
    unless ok == goal do throwError "comparison failed: {act} and {ref}"
    logInfo m!"L4_TYPE {act} {ref} {ok}"
  check ``length_balance ``expected true
  for bad in [``extra, ``smaller, ``weaker, ``noFree] do check ``length_balance bad false
  check ``length_le_rows ``correct true
  for bad in [``wrongScale, ``wrongConstant, ``missingRow] do check ``length_le_rows bad false
