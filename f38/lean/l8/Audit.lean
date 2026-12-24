import ZiminF38

/-! Use exactly the traversal behind Lean.collectAxioms. Sharing its visited
set across roots computes the union of their transitive axioms in a single
pass per class. This avoids traversing the entire lower certificate once per
theorem. The driver cross-checks every root against expected modules and separately
validates generated compiler specializations, which are never permitted
as axioms in the logical classes. -/
open Lean Elab Command in
run_cmd do
  let env ← getEnv
  let mut own : Std.HashSet Nat := {}
  for i in [0:env.header.moduleNames.size] do
    let mod := env.header.moduleNames[i]!
    if mod.getRoot == `ZiminF38 || [`LocalDefs, `Local, `PackedBase, `Packed, `SeamsData, `Group, `NormBridge].contains mod then
      own := own.insert i
      logInfo m!"L8_IMPORT {mod}"
  let mut rows : Array String := #[]
  let mut theorems : Array Name := #[]
  let mut defs : Array Name := #[]
  let mut stages : Array Name := #[]
  for (name, info) in env.constants.map₁.toList do
    let some idx := env.getModuleIdxFor? name | continue
    unless own.contains idx.toNat do continue
    let mod := env.header.moduleNames[idx.toNat]!
    match info with
    | .axiomInfo _ => rows := rows.push s!"L8_DECL_AXIOM {mod} {name}"
    | .thmInfo _ =>
      theorems := theorems.push name
      rows := rows.push s!"L8_THM {mod} {name}"
    | .defnInfo _ =>
      if name.toString.endsWith "._cstage1" || name.toString.endsWith "._cstage2" then
        stages := stages.push name
      else
        defs := defs.push name
      rows := rows.push s!"L8_DEF {mod} {name}"
    | .opaqueInfo _ | .quotInfo _ => throwError "Unexpected declaration {name}"
    | _ => pure ()
  IO.FS.writeFile "logs/declarations.txt" (String.join ((rows.qsort (· < ·)).toList.map (· ++ "\n")))
  for (kind, roots) in [("THM", theorems), ("DEF", defs), ("STAGE", stages)] do
    let walk : Lean.CollectAxioms.M Unit := roots.forM Lean.CollectAxioms.collect
    let (_, state) := (walk.run env).run {}
    let axs := state.axioms
    let sorted := (axs.map toString).qsort (· < ·)
    logInfo m!"L8_UNION {kind} {roots.size} [{", ".intercalate sorted.toList}]"
    unless kind == "STAGE" do
      for ax in axs do
        unless [`propext, `Classical.choice, `Quot.sound].contains ax do
          throwError "Unexpected axiom {ax} in {kind} closure"
