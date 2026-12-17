import ZiminF37

/-! The public import alone must expose all twelve closed theorems. Compare Lean expressions
before any unfolding. The separate export audit compares the same signatures with the isolated
L1 specification and checks the contents of the witness and the complete proof tree. -/

namespace F37Contract
open Lean Elab Command Term Meta

def requireRoot (n : Name) (statement : Term) : CommandElabM Unit := do
  let info ← getConstInfo n
  let t ← liftTermElabM do
    let e ← elabTerm statement none
    Term.synthesizeSyntheticMVarsNoPostponing
    instantiateMVars e
  unless info.isTheorem && info.levelParams.isEmpty && !t.hasMVar && info.type == t do
    throwError "L8_TYPE_MISMATCH {n}: found {info.type}, expected {t}"
  logInfo m!"L8_TYPE_OK {n}"

run_cmd do
  requireRoot ``ZiminF37.witness_spelling
    (← `(ZiminF37.witness.map ZiminF37.encodeLetter = ZiminF37.source.toList))
  requireRoot ``ZiminF37.witness_length (← `(ZiminF37.witness.length = 1735692))
  requireRoot ``ZiminF37.witness_free (← `(ZiminF37.Free 3 ZiminF37.witness))
  requireRoot ``ZiminF37.lower_bound
    (← `(∃ w : List ZiminF37.Letter, w.length = 1735692 ∧ ZiminF37.Free 3 w))
  requireRoot ``ZiminF37.lower_bound_morphic
    (← `(∃ w : List ZiminF37.Letter, w.length = 1735692 ∧
        ¬ ∃ v, ZiminF37.MorphicInstance 3 v ∧ ZiminF37.Factor v w))
  requireRoot ``ZiminF37.free_prefix
    (← `(∀ (N : Nat) (hN : N ≤ 1735692),
        (ZiminF37.witness.take N).length = N ∧ ZiminF37.Free 3 (ZiminF37.witness.take N)))
  requireRoot ``ZiminF37.upper_bound
    (← `(∀ (w : List ZiminF37.Letter) (hw : ZiminF37.Free 3 w), w.length ≤ 1735692))
  requireRoot ``ZiminF37.unavoidableAt_iff_morphic
    (← `(∀ N : Nat, ZiminF37.UnavoidableAt N ↔ ZiminF37.MorphicUnavoidableAt N))
  requireRoot ``ZiminF37.unavoidableAt_iff
    (← `(∀ N : Nat, ZiminF37.UnavoidableAt N ↔ 1735693 ≤ N))
  requireRoot ``ZiminF37.morphicUnavoidableAt_iff
    (← `(∀ N : Nat, ZiminF37.MorphicUnavoidableAt N ↔ 1735693 ≤ N))
  requireRoot ``ZiminF37.f_3_7 (← `(IsLeast {N : Nat | ZiminF37.UnavoidableAt N} 1735693))
  requireRoot ``ZiminF37.f_3_7_morphic
    (← `(IsLeast {N : Nat | ZiminF37.MorphicUnavoidableAt N} 1735693))

/-- Follow proof values through the project's theorems. Do not descend into definitions
such as the packed word and the anchor table. -/
def proofNodes (env : Environment) (root : Name) : NameSet := Id.run do
  let mut seen : NameSet := {}
  let mut todo := #[root]
  while !todo.isEmpty do
    let n := todo.back!
    todo := todo.pop
    if seen.contains n then continue
    let some idx := env.getModuleIdxFor? n | continue
    unless env.header.moduleNames[idx.toNat]!.toString.startsWith "ZiminF37." do continue
    let some (.thmInfo info) := env.find? n | continue
    seen := seen.insert n
    for d in info.value.getUsedConstants do
      unless seen.contains d do todo := todo.push d
  return seen

set_option maxHeartbeats 8000000 in
run_cmd do
  let env ← getEnv
  let start := ``ZiminF37.unavoidableAt_iff
  let bridge := ``ZiminF37.morphicUnavoidableAt_iff
  let seen := proofNodes env start
  let required := [
    ``ZiminF37.free_prefix, ``ZiminF37.witness_length, ``ZiminF37.witness_free,
    ``ZiminF37.witness_checked, ``ZiminF37.witness_all_starts, ``ZiminF37.free_of_covered,
    ``ZiminF37.Lower.span0000_3390, ``ZiminF37.pilot0, ``ZiminF37.Lower.range0002,
    ``ZiminF37.Lower.range1695, ``ZiminF37.Lower.range3388, ``ZiminF37.pilot3389,
    ``ZiminF37.upper_bound, ``ZiminF37.L7.paired_length, ``ZiminF37.L7.scaled_row,
    ``ZiminF37.L7.chain_budget, ``ZiminF37.L7.budget_total, ``ZiminF37.L7.small_cover,
    ``ZiminF37.L6.paired_remains, ``ZiminF37.L5.five_remains, ``ZiminF37.L4.H_nonneg]
  for n in required do
    unless seen.contains n do throwError "L8_MISSING_PROOF {start} {n}"
    logInfo m!"L8_PATH_OK {start} {n}"
  for (root, dep) in [(bridge, start), (bridge, ``ZiminF37.unavoidableAt_iff_morphic),
                       (``ZiminF37.f_3_7, start), (``ZiminF37.f_3_7_morphic, bridge)] do
    let some (.thmInfo info) := env.find? root | throwError "L8_MISSING_ROOT {root}"
    unless info.value.getUsedConstants.contains dep do
      throwError "L8_MISSING_PROOF {root} {dep}"
    logInfo m!"L8_EDGE_OK {root} {dep}"

end F37Contract

#print axioms ZiminF37.witness_spelling
#print axioms ZiminF37.witness_length
#print axioms ZiminF37.witness_free
#print axioms ZiminF37.lower_bound
#print axioms ZiminF37.lower_bound_morphic
#print axioms ZiminF37.free_prefix
#print axioms ZiminF37.upper_bound
#print axioms ZiminF37.unavoidableAt_iff_morphic
#print axioms ZiminF37.unavoidableAt_iff
#print axioms ZiminF37.morphicUnavoidableAt_iff
#print axioms ZiminF37.f_3_7
#print axioms ZiminF37.f_3_7_morphic
