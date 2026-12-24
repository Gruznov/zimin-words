import ZiminF38

/- Exact syntactic type checks under the public import alone. Adapted from F37 L8. -/
namespace F38Contract
open ZiminF38 Lean Elab Command Term Meta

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
  requireRoot ``ZiminF38.lower_bound (← `(∃ w : List (Fin 8), w.length = 27595656 ∧ Free 3 w))
  requireRoot ``ZiminF38.lower_bound_morphic (← `(∃ w : List Letter, w.length = 27595656 ∧ ¬ ∃ v, MorphicInstance 3 v ∧ Factor v w))
  requireRoot ``ZiminF38.free_prefix (← `(∃ w : List Letter, w.length = 27595656 ∧
      ∀ N : Nat, N ≤ 27595656 → (w.take N).length = N ∧ Free 3 (w.take N)))
  requireRoot ``ZiminF38.upper_bound (← `(∀ w : List Letter, Free 3 w → w.length ≤ 27595656))
  requireRoot ``ZiminF38.free_length_iff (← `(∀ N : Nat, (∃ w : List Letter, w.length = N ∧ Free 3 w) ↔ N ≤ 27595656))
  requireRoot ``ZiminF38.longest_free (← `(IsGreatest {N : Nat | ∃ w : List Letter, w.length = N ∧ Free 3 w} 27595656))
  requireRoot ``ZiminF38.unavoidableAt_iff_morphic (← `(∀ N : Nat, UnavoidableAt N ↔ MorphicUnavoidableAt N))
  requireRoot ``ZiminF38.L7.unavoidable (← `(UnavoidableAt 27595657))
  requireRoot ``ZiminF38.unavoidableAt_iff (← `(∀ N : Nat, UnavoidableAt N ↔ 27595657 ≤ N))
  requireRoot ``ZiminF38.morphicUnavoidableAt_iff (← `(∀ N : Nat, MorphicUnavoidableAt N ↔ 27595657 ≤ N))
  requireRoot ``ZiminF38.explicitAt_iff (← `(∀ N : Nat, ExplicitAt N ↔ 27595657 ≤ N))
  requireRoot ``ZiminF38.f_3_8 (← `(IsLeast {N : Nat | UnavoidableAt N} 27595657))
  requireRoot ``ZiminF38.f_3_8_morphic (← `(IsLeast {N : Nat | MorphicUnavoidableAt N} 27595657))
  requireRoot ``ZiminF38.f_3_8_explicit (← `(IsLeast {N : Nat | ExplicitAt N} 27595657))

end F38Contract
