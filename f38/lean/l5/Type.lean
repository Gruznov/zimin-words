import ZiminF38.L5.Final

/-! Check the exact kernel type and reject shifts of all three parts of the length bound. -/
open ZiminF38 ZiminF38.L4 ZiminF38.L5

def expected := ∀ w : List (Fin 8), Free 3 w → RowBounds w
def extra := ∀ w : List (Fin 8), Free 3 w → w ≠ [] → RowBounds w
def smaller := ∀ w : List (Fin 7), Free 3 w → RowBounds (w.map Fin.castSucc)
def weaker := ∀ w : List (Fin 8), Free 2 w → RowBounds w
def noFree := ∀ w : List (Fin 8), RowBounds w
def rowsGoal (c k : Int) (r : Nat) := ∀ w : List (Fin 8), Free 3 w →
  k * (w.length : Int) ≤ c + rowPay w r
def correct := rowsGoal 57592728 3 6
def wrongScale := rowsGoal 57592728 1 6
def wrongConstant := rowsGoal 57592727 3 6
def wrongRow := rowsGoal 57592728 3 7
def upper := UnavoidableAt 30809737
def offByOne := UnavoidableAt 30809736
def sharp := UnavoidableAt 27595657

set_option maxHeartbeats 2000000
open Lean Elab Command Meta in
run_cmd do
  let check (act ref : Name) (goal : Bool) : CommandElabM Unit := do
    let x := (← getConstInfo act).type
    let some y := (← getConstInfo ref).value? | throwError "expected a definition"
    let ok ← liftTermElabM do Meta.isDefEq x y
    unless ok == goal do throwError "comparison failed: {act} and {ref}"
    logInfo m!"L5_TYPE {act} {ref} {ok}"
  check ``row_bounds ``expected true
  for bad in [``extra, ``smaller, ``weaker, ``noFree] do check ``row_bounds bad false
  check ``six_remains ``correct true
  for bad in [``wrongScale, ``wrongConstant, ``wrongRow] do check ``six_remains bad false
  check ``coarse_upper ``upper true
  for bad in [``offByOne, ``sharp] do check ``coarse_upper bad false
