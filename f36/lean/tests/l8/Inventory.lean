import ZiminF36

/-! Every declaration contributed by the own modules `ZiminF36.*` of the whole proof closure behind
the public import `ZiminF36` (both branches and `ZiminF36.Exact`), with its module and kind. Private,
compiler and equation auxiliaries are listed separately, so that the audit cannot silently skip a
theorem. Same method as tests/l7/Inventory.lean, over the closure of `ZiminF36`. -/

open Lean Elab Command in
run_cmd do
  let env ← getEnv
  let mut own : Std.HashMap Nat Name := {}
  for i in [0:env.header.moduleNames.size] do
    let mod := env.header.moduleNames[i]!
    if mod.toString.startsWith "ZiminF36." || mod == `ZiminF36 then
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
    rows := rows.push s!"L8_DECL {vis} {kind} {name} {mod}"
  for row in rows.qsort (· < ·) do
    logInfo row
