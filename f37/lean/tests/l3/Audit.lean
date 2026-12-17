import ZiminF37.L3.Final

/-! Inspect the environment before importing the executable test harness. -/
open Lean Elab Command in
run_cmd do
  let env ← getEnv
  let mut own : Std.HashSet Nat := {}
  for i in [0:env.header.moduleNames.size] do
    let mod := env.header.moduleNames[i]!
    if mod.toString.startsWith "Zimin" then
      own := own.insert i
      logInfo m!"L3_IMPORT {mod}"
  let mut rows : Array String := #[]
  for (name, info) in env.constants.map₁.toList do
    let some idx := env.getModuleIdxFor? name | continue
    unless own.contains idx.toNat do continue
    let mod := env.header.moduleNames[idx.toNat]!
    match info with
    | .axiomInfo _ => rows := rows.push s!"L3_DECL_AXIOM {mod} {name}"
    | .thmInfo _ | .defnInfo _ | .opaqueInfo _ =>
      let axs ← liftCoreM (Lean.collectAxioms name)
      let sorted := (axs.map toString).qsort (· < ·)
      -- The companion check classifies generated compiler stages separately.
      -- No exception is allowed in the dependencies of any theorem.
      if info.isTheorem then
        for ax in sorted do
          unless ["propext", "Classical.choice", "Quot.sound"].contains ax do
            throwError "Unexpected axiom {ax} in {name}"
      let k := if info.isTheorem then "THM" else "DEF"
      rows := rows.push s!"L3_{k} {mod} {name} [{", ".intercalate sorted.toList}]"
    | _ => pure ()
  for row in rows.qsort (· < ·) do
    logInfo row
