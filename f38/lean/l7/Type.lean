import ZiminF38.L7.Final
open ZiminF38 ZiminF38.L3 ZiminF38.L4 ZiminF38.L5 ZiminF38.L6 ZiminF38.L7

def target := ∀ w : List (Fin 8), Free 3 w → w.length ≤ 27595656
def offByOne := ∀ w : List (Fin 8), Free 3 w → w.length ≤ 27595657
def stronger := ∀ w : List (Fin 8), Free 3 w → w.length ≤ 27595655
def wrongAlphabet := ∀ w : List (Fin 7), Free 3 w → w.length ≤ 27595656
def wrongZ := ∀ w : List (Fin 8), Free 2 w → w.length ≤ 27595656
def extra := ∀ w : List (Fin 8), Free 3 w → H w = 0 → w.length ≤ 27595656
def rowGoal := ∀ {w : List (Fin 8)}, Free 3 w → rowPay w 6 ≤ 25194240
def coarse := ∀ {w : List (Fin 8)}, Free 3 w → rowPay w 6 ≤ 34836480
def wrongRank := ∀ {w : List (Fin 8)}, Free 3 w → rowPay w 5 ≤ 25194240
def wrongUnit := ∀ {w : List (Fin 8)}, Free 3 w → rowPay w 6 ≤ 352719360
def noFree := ∀ {w : List (Fin 8)}, rowPay w 6 ≤ 25194240
def byMarks := ∀ {w : List (Fin 8)}, Free 3 w →
  14 * rowPay w 6 ≤ ∑ k ∈ chains w 6, ∑ m ∈ used w k, (14 * beta 6 m + premium m)
def byVisits := ∀ {w : List (Fin 8)}, Free 3 w →
  14 * rowPay w 6 ≤ ∑ k ∈ chains w 6, ∑ a ∈ members w k, chargeBudget (key a)
def wrongScale := ∀ {w : List (Fin 8)}, Free 3 w →
  42 * rowPay w 6 ≤ ∑ k ∈ chains w 6, ∑ m ∈ used w k, chargeBudget m
def paid := ∀ {w : List (Fin 8)}, Free 3 w → 3 * (w.length : Int) + H w ≤ 82786968
def noLoss := ∀ {w : List (Fin 8)}, Free 3 w → 3 * (w.length : Int) ≤ 82786968
def wrongLoss := ∀ {w : List (Fin 8)}, Free 3 w → 3 * (w.length : Int) - H w ≤ 82786968
def critical := ∀ w : List (Fin 8), w.length = 27595657 → Contains 3 w
def shorter := UnavoidableAt 27595656
def longer := UnavoidableAt 27595658

set_option maxHeartbeats 2000000
open Lean Elab Command Meta in
run_cmd do
  let check (act ref : Name) (goal : Bool) : CommandElabM Unit := do
    let x := (← getConstInfo act).type
    let some y := (← getConstInfo ref).value? | throwError "expected a definition"
    let ok ← liftTermElabM do Meta.isDefEq x y
    unless ok == goal do throwError "comparison failed: {act} and {ref}"
    logInfo m!"L7_TYPE {act} {ref} {ok}"
  check ``upper_bound ``target true
  for bad in [``offByOne, ``stronger, ``wrongAlphabet, ``wrongZ, ``extra] do
    check ``upper_bound bad false
  check ``row_6 ``rowGoal true
  for bad in [``coarse, ``wrongRank, ``wrongUnit, ``noFree] do check ``row_6 bad false
  check ``row_to_used ``byMarks true
  for bad in [``byVisits, ``wrongScale] do check ``row_to_used bad false
  check ``L7.balance ``paid true
  for bad in [``noLoss, ``wrongLoss] do check ``L7.balance bad false
  check ``L7.unavoidable ``critical true
  for bad in [``shorter, ``longer] do check ``L7.unavoidable bad false
