import ZiminF36.L7.Final

/-! The exact statement of the final theorem of the upper branch. The declared type of
`ZiminF36.upper_bound` is compared with the elaboration of the required statement; the alphabet and
the semantics are the accepted definitions. -/

open Lean Elab Command Term Meta in
run_cmd do
  let info ← getConstInfo ``ZiminF36.upper_bound
  let expected ← liftTermElabM do
    let e ← elabTerm (← `(∀ w : List ZiminF36.Letter, ZiminF36.Free 3 w → w.length ≤ 125274)) none
    instantiateMVars e
  let isThm := match info with
    | .thmInfo _ => true
    | _ => false
  if isThm && info.type == expected then
    logInfo m!"L7_UPPER_TYPE_OK {info.type}"
  else
    throwError m!"L7_UPPER_TYPE_MISMATCH {info.type} expected {expected}"

example : ZiminF36.Letter = Fin 6 := rfl
example : ∀ w : List (Fin 6), ZiminF36.Free 3 w → w.length ≤ 125274 := ZiminF36.upper_bound

#check @ZiminF36.upper_bound
#print axioms ZiminF36.upper_bound
#print ZiminF36.Letter
#print ZiminF36.Free
#print ZiminF36.Contains
#print ZiminF36.Instance
#print ZiminF36.Factor
