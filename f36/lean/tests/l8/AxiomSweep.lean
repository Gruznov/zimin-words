import ZiminF36

/-! The axioms behind every theorem and definition of the own modules `ZiminF36.*` of the whole
proof closure behind the public import `ZiminF36`, including private and generated ones. Same method
as tests/l7/AxiomSweep.lean. The verification requires every theorem to depend only on propext,
Classical.choice, Quot.sound. Declarations of axiom kind are listed separately; the verification
requires that they are compiler specializations and that only code-generation stages refer to them. -/

open Lean Elab Command in
run_cmd do
  let env ← getEnv
  let mut own : Std.HashSet Nat := {}
  for i in [0:env.header.moduleNames.size] do
    let mod := env.header.moduleNames[i]!
    if mod.toString.startsWith "ZiminF36." || mod == `ZiminF36 then
      own := own.insert i
  let mut rows : Array String := #[]
  for (name, info) in env.constants.map₁.toList do
    let some idx := env.getModuleIdxFor? name | continue
    unless own.contains idx.toNat do continue
    match info with
    | .axiomInfo _ => rows := rows.push s!"L8_AXIOM_DECL {name}"
    | .thmInfo _ | .defnInfo _ =>
      let axs ← liftCoreM (Lean.collectAxioms name)
      let sorted := (axs.map toString).qsort (· < ·)
      rows := rows.push s!"L8_AXIOMS {name} [{", ".intercalate sorted.toList}]"
    | _ => pure ()
  for row in rows.qsort (· < ·) do
    logInfo row
