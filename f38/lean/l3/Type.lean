import ZiminF38.L3.Final

/-! Check the exact kernel type and reject shifts of all three key bounds. -/
open ZiminF38 ZiminF38.L3

def expected := ∀ w : List (Fin 8), Free 3 w → CutScanChains w
def extra := ∀ w : List (Fin 8), Free 3 w → w ≠ [] → CutScanChains w
def smaller := ∀ w : List (Fin 7), Free 3 w → CutScanChains (w.map Fin.castSucc)
def weaker := ∀ w : List (Fin 8), Free 2 w → CutScanChains w
def noFree := ∀ w : List (Fin 8), CutScanChains w
def expectedCuts := ∀ {w : List (Fin 8)}, Free 3 w → (gaps w).length ≤ 8
def wrongCuts := ∀ {w : List (Fin 8)}, Free 3 w → (gaps w).length ≤ 7
def expectedParts := ∀ {w : List (Fin 8)}, Free 3 w → (pieces w).length ≤ 9
def wrongParts := ∀ {w : List (Fin 8)}, Free 3 w → (pieces w).length ≤ 8
def expectedLoss := ∀ {w : List (Fin 8)}, Free 3 w → (deleted w).card ≤ 16
def wrongLoss := ∀ {w : List (Fin 8)}, Free 3 w → (deleted w).card ≤ 14

open Lean Elab Command Meta in
run_cmd do
  let check (act ref : Name) (goal : Bool) : CommandElabM Unit := do
    let x := (← getConstInfo act).type
    let some y := (← getConstInfo ref).value? | throwError "expected a definition"
    let ok ← liftTermElabM do Meta.isDefEq x y
    unless ok == goal do throwError "comparison failed: {act} and {ref}"
    logInfo m!"L3_TYPE {act} {ref} {ok}"
  check ``cut_scan_chains ``expected true
  for bad in [``extra, ``smaller, ``weaker, ``noFree] do check ``cut_scan_chains bad false
  check ``gaps_length_le_eight ``expectedCuts true
  check ``gaps_length_le_eight ``wrongCuts false
  check ``pieces_length_le_nine ``expectedParts true
  check ``pieces_length_le_nine ``wrongParts false
  check ``deleted_card_le_sixteen ``expectedLoss true
  check ``deleted_card_le_sixteen ``wrongLoss false
