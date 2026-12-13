import ZiminF36.L7.Final

/-! Every declaration contributed by the own modules `ZiminF36.*` of the L7 closure (the shared
semantics, L3, L4, L5, L6 and L7), with its module and kind. Private, compiler and equation auxiliaries are
listed separately, so that the audit cannot silently skip a theorem. -/

open Lean Elab Command in
run_cmd do
  let env ← getEnv
  let mut own : Std.HashMap Nat Name := {}
  for i in [0:env.header.moduleNames.size] do
    let mod := env.header.moduleNames[i]!
    if mod.toString.startsWith "ZiminF36." then
      own := own.insert i mod
  let mut rows : Array String := #[]
  for (name, info) in env.constants.map₁.toList do
    let some idx := env.getModuleIdxFor? name | continue
    let some mod := own[idx.toNat]? | continue
    let kind := match info with
      | .thmInfo _ => "theorem"
      | .defnInfo _ => "def"
      | .inductInfo _ => "inductive"
      | .ctorInfo _ => "ctor"
      | .recInfo _ => "rec"
      | .axiomInfo _ => "AXIOM"
      | .opaqueInfo _ => "opaque"
      | .quotInfo _ => "quot"
    let vis := if isPrivateName name then "private"
      else if name.isInternal then "internal" else "public"
    rows := rows.push s!"L7_DECL {vis} {kind} {name} {mod}"
  for row in rows.qsort (· < ·) do
    logInfo row
