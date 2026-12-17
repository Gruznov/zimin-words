import ZiminF37.Exact

/-! Every declaration contributed by the own modules in the combined closure, with its kind. Private and compiler or
equation auxiliaries are listed separately, so that the audit cannot silently skip a theorem. -/

open Lean Elab Command in
run_cmd do
  let env ← getEnv
  let own : Std.HashSet Nat := Id.run do
    let mut s := {}
    for i in [0:env.header.moduleNames.size] do
      if (env.header.moduleNames[i]!).toString.startsWith "ZiminF37." then
        s := s.insert i
    return s
  let mut rows : Array String := #[]
  for (name, info) in env.constants.map₁.toList do
    let some idx := env.getModuleIdxFor? name | continue
    unless own.contains idx.toNat do continue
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
    rows := rows.push s!"L8_DECL {vis} {kind} {name}"
  for row in rows.qsort (· < ·) do
    logInfo row
