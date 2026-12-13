import ZiminF36

/-! The twelve public roots of the plan, opened by the single public import `ZiminF36`.

For each root the declared type is compared, as a Lean expression, with the elaboration of the
statement specified in L1Reference.lean; the declaration must be a theorem without universe parameters.
`#print axioms` is printed for every root. For the four new theorems of `ZiminF36.Exact` the direct
project constants of the proof value and the reachability of fixed nodes of both branches (following
proof and definition values only) are printed. -/

open Lean Elab Command Term Meta

/-- Compare the declared type of a root with the elaborated required statement. -/
def checkRoot (name : Name) (stx : Term) : CommandElabM Unit := do
  let info ← getConstInfo name
  let expected ← liftTermElabM do
    let e ← elabTerm stx none
    Term.synthesizeSyntheticMVarsNoPostponing
    instantiateMVars e
  let isThm := match info with
    | .thmInfo _ => true
    | _ => false
  if isThm && info.levelParams.isEmpty && !expected.hasMVar && info.type == expected then
    logInfo m!"L8_TYPE_OK {name}"
  else
    throwError m!"L8_TYPE_MISMATCH {name}: {info.type} expected {expected}"

run_cmd do
  let stx ← `(ZiminF36.witness.map ZiminF36.encodeLetter = ZiminF36.source.toList)
  checkRoot ``ZiminF36.witness_spelling stx

run_cmd do
  let stx ← `(ZiminF36.witness.length = 125274)
  checkRoot ``ZiminF36.witness_length stx

run_cmd do
  let stx ← `(ZiminF36.Free 3 ZiminF36.witness)
  checkRoot ``ZiminF36.witness_free stx

run_cmd do
  let stx ← `(∃ w : List ZiminF36.Letter, w.length = 125274 ∧ ZiminF36.Free 3 w)
  checkRoot ``ZiminF36.lower_bound stx

run_cmd do
  let stx ← `(∃ w : List ZiminF36.Letter, w.length = 125274 ∧
      ¬ ∃ v, ZiminF36.MorphicInstance 3 v ∧ ZiminF36.Factor v w)
  checkRoot ``ZiminF36.lower_bound_morphic stx

run_cmd do
  let stx ← `(∀ (N : Nat) (_hN : N ≤ 125274),
      (ZiminF36.witness.take N).length = N ∧ ZiminF36.Free 3 (ZiminF36.witness.take N))
  checkRoot ``ZiminF36.free_prefix stx

run_cmd do
  let stx ← `(∀ w : List ZiminF36.Letter, ZiminF36.Free 3 w → w.length ≤ 125274)
  checkRoot ``ZiminF36.upper_bound stx

run_cmd do
  let stx ← `(∀ N : Nat, ZiminF36.UnavoidableAt N ↔ ZiminF36.MorphicUnavoidableAt N)
  checkRoot ``ZiminF36.unavoidableAt_iff_morphic stx

run_cmd do
  let stx ← `(∀ N : Nat, ZiminF36.UnavoidableAt N ↔ 125275 ≤ N)
  checkRoot ``ZiminF36.unavoidableAt_iff stx

run_cmd do
  let stx ← `(∀ N : Nat, ZiminF36.MorphicUnavoidableAt N ↔ 125275 ≤ N)
  checkRoot ``ZiminF36.morphicUnavoidableAt_iff stx

run_cmd do
  let stx ← `(IsLeast {N : Nat | ZiminF36.UnavoidableAt N} 125275)
  checkRoot ``ZiminF36.f_3_6 stx

run_cmd do
  let stx ← `(IsLeast {N : Nat | ZiminF36.MorphicUnavoidableAt N} 125275)
  checkRoot ``ZiminF36.f_3_6_morphic stx

/-- Constants reached from the value of `root`, following proof and definition values only. -/
def reach (env : Environment) (root : Name) : NameSet := Id.run do
  let mut seen : NameSet := {}
  let mut todo : Array Name := #[root]
  while !todo.isEmpty do
    let n := todo.back!
    todo := todo.pop
    if seen.contains n then continue
    seen := seen.insert n
    if let some info := env.find? n then
      if let some v := info.value? then
        for d in v.getUsedConstants do
          unless seen.contains d do
            todo := todo.push d
  return seen

run_cmd do
  let env ← getEnv
  let keys : List Name := [
    ``ZiminF36.free_prefix, ``ZiminF36.witness_free, ``ZiminF36.witness_checked,
    ``ZiminF36.witness_all_starts, ``ZiminF36.free_of_covered, ``ZiminF36.witness_length,
    ``ZiminF36.pilot0, ``ZiminF36.Lower.range002, ``ZiminF36.Lower.range243, ``ZiminF36.pilot244,
    ``ZiminF36.upper_bound, ``ZiminF36.L7.double_length, ``ZiminF36.L7.double_balance,
    ``ZiminF36.L7.chain_pair_budget, ``ZiminF36.L7.label_budget_sum, ``ZiminF36.L6.paired_remains,
    ``ZiminF36.L6.row_pair, ``ZiminF36.L6.free_reverse, ``ZiminF36.L5.four_remains,
    ``ZiminF36.L5.sum_used_le, ``ZiminF36.L4.H_nonneg, ``ZiminF36.L4.beta_sum_four,
    ``ZiminF36.unavoidableAt_iff_morphic, ``ZiminF36.unavoidableAt_iff,
    ``ZiminF36.morphicUnavoidableAt_iff]
  for root in [``ZiminF36.unavoidableAt_iff, ``ZiminF36.morphicUnavoidableAt_iff,
               ``ZiminF36.f_3_6, ``ZiminF36.f_3_6_morphic] do
    let info ← getConstInfo root
    let direct := ((info.value?.map Expr.getUsedConstants).getD #[]).filter
      (fun n => n.toString.startsWith "ZiminF36.")
    let direct := (direct.map toString).qsort (· < ·)
    logInfo m!"L8_DIRECT {root} [{", ".intercalate direct.toList}]"
    let seen := reach env root
    let project := seen.toList.filter (fun n => n.toString.startsWith "ZiminF36.")
    logInfo m!"L8_REACH_COUNT {root} {project.length}"
    for key in keys do
      logInfo m!"L8_REACH {root} {key} {seen.contains key}"

#print axioms ZiminF36.witness_spelling
#print axioms ZiminF36.witness_length
#print axioms ZiminF36.witness_free
#print axioms ZiminF36.lower_bound
#print axioms ZiminF36.lower_bound_morphic
#print axioms ZiminF36.free_prefix
#print axioms ZiminF36.upper_bound
#print axioms ZiminF36.unavoidableAt_iff_morphic
#print axioms ZiminF36.unavoidableAt_iff
#print axioms ZiminF36.morphicUnavoidableAt_iff
#print axioms ZiminF36.f_3_6
#print axioms ZiminF36.f_3_6_morphic
