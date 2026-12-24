import ZiminF38.L6.Final

open ZiminF38 ZiminF38.L3 ZiminF38.L4 ZiminF38.L5 ZiminF38.L6

def expected := ∀ {w : List (Fin 8)}, Free 3 w → ∀ {k : ChainId}, k ∈ chains w 6 →
  14 * chainPay w k ≤ ∑ m ∈ used w k, (14 * beta 6 m + premium m)
def varied (a b c : Int) (r d : Nat) :=
  ∀ {w : List (Fin 8)}, Free 3 w → ∀ {k : ChainId}, k ∈ chains w r →
    a * chainPay w k ≤ ∑ m ∈ used w k, (b * beta d m + c * premium m)
def scaled := varied 42 14 1 6 6
def wrongBeta := varied 14 6 1 6 6
def missing := varied 14 14 0 6 6
def doubledPremium := varied 14 14 2 6 6
def wrongRank := varied 14 14 1 5 6
def wrongPrice := varied 14 14 1 6 5
def extra := ∀ {w : List (Fin 8)}, Free 3 w → ∀ {k : ChainId}, k ∈ chains w 6 →
  Twice w k → 14 * chainPay w k ≤ ∑ m ∈ used w k, (14 * beta 6 m + premium m)
def visits := ∀ {w : List (Fin 8)}, Free 3 w → ∀ {k : ChainId}, k ∈ chains w 6 →
  14 * chainPay w k ≤ ∑ a ∈ members w k, (14 * beta 6 (key a) + premium (key a))
def allVertices := ∀ v : Fin 128, ∀ i : Fin 7, 14 * triple (vertex v.val) i.val ≤ incident (vertex v.val)
def tooFew := ∀ v : Fin 127, ∀ i : Fin 7, 14 * triple (vertex v.val) i.val ≤ incident (vertex v.val)
def fixed := ∀ v : Fin 128, 14 * triple (vertex v.val) 2 ≤ incident (vertex v.val)
set_option maxHeartbeats 2000000
open Lean Elab Command Meta in
run_cmd do
  let check (act ref : Name) (goal : Bool) : CommandElabM Unit := do
    let x := (← getConstInfo act).type
    let some y := (← getConstInfo ref).value? | throwError "expected a definition"
    let ok ← liftTermElabM do Meta.isDefEq x y
    unless ok == goal do throwError "comparison failed: {act} and {ref}"
    logInfo m!"L6_TYPE {act} {ref} {ok}"
  check ``six_chain ``expected true
  for bad in [``scaled, ``wrongBeta, ``missing, ``doubledPremium, ``wrongRank, ``wrongPrice,
              ``extra, ``visits] do check ``six_chain bad false
  check ``cover_check ``allVertices true
  for bad in [``tooFew, ``fixed] do check ``cover_check bad false
