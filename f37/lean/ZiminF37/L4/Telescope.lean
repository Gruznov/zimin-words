import ZiminF37.L4.Potential

/-!
# L4 · telescoping the actual scan of one piece

For the runs `rs` of a piece, `Σ net = |piece| − 14 + Φ(final)` (`net_telescope`). Splitting each
step into its payment and its loss (`local_account`) gives the exact balance of the piece:
`|J| = 14 − Φ(final) − Σ s + Σ pay` (`piece_balance`).
-/

namespace ZiminF37.L4
open L3

theorem steps_snoc (rs : List Run) (r : Run) :
    steps (rs ++ [r]) = steps rs ++
       [⟨rs.length, r, longest rs, classify (longest rs) r.letter⟩] := by
  apply List.ext_getElem
  · simp [steps]
  · intro i hi hj
    by_cases h : i < rs.length
    · have h' : i < (steps rs).length := by simpa [steps] using h
      rw [List.getElem_append_left h']
      simp only [steps, List.getElem_mapIdx, List.getElem_append_left h,
        List.take_append_of_le_length (Nat.le_of_lt h)]
    · have e : i = rs.length := by simp [steps] at hi; omega
      subst i
      simp [steps, List.getElem_append_right, List.take_append_of_le_length]

/-- Total length of a list of runs, as an integer. -/
def widths (rs : List Run) : Int := (rs.map (fun r => (r.size : Int))).sum

/-- Exact telescoping: the empty tail has potential 14. -/
theorem net_telescope (rs : List Run) :
    ((steps rs).map net).sum = widths rs - 14 + phi (longest rs) := by
  induction rs using List.reverseRecOn with
  | nil => simp [steps, widths, longest]
  | append_singleton rs r ih =>
    let s : Step := ⟨rs.length, r, longest rs, classify (longest rs) r.letter⟩
    have mem : s ∈ steps (rs ++ [r]) := by simp [steps_snoc, s]
    have after := state_after _ _ mem
    change afterState s = longest ((rs ++ [r]).take (rs.length + 1)) at after
    rw [List.take_of_length_le (by simp)] at after
    rw [steps_snoc, List.map_append, List.sum_append, ih]
    change _ + ([net s]).sum = _
    simp only [List.sum_cons, List.sum_nil, add_zero, net, after]
    change _ + ((r.size : Int) - phi (longest rs) + _) = _
    simp [widths]; omega

private theorem sum_charge_slack {xs : List Step} (pid : Nat) (all : List Step)
    (h : ∀ s ∈ xs, net s = ((s.charge pid all).map pay).getD 0 - slack s) :
    (xs.map net).sum =
      ((xs.filterMap (Step.charge pid all)).map pay).sum - (xs.map slack).sum := by
  induction xs with
  | nil => simp
  | cons s xs ih =>
    have e := h s (by simp)
    have t := ih (fun q hq => h q (by simp [hq]))
    cases hs : s.charge pid all <;> simp [hs, List.filterMap_cons] at e ⊢ <;> omega

theorem widths_eq_length (rs : List Run) :
    widths rs = ((rs.flatMap Run.word).length : Int) := by
  induction rs with
  | nil => rfl
  | cons x xs ih => simp [widths, Run.word] at *; omega

/-- `Φ` of the final tail of a piece. -/
def finalPhi (w : List Letter) (J : Span) : Int := phi (longest (pieceRuns w J))

/-- Sum of the losses `s` of all first and new runs of a piece. -/
def pieceSlack (w : List Letter) (J : Span) : Int := ((steps (pieceRuns w J)).map slack).sum

/-- Exact balance of one piece of the cut. -/
theorem piece_balance {w : List Letter} {J : Span} (hJ : J ∈ pieces w) (pid : Nat) :
    (J.size : Int) =
      14 - finalPhi w J - pieceSlack w J + ((pieceCharges w pid J).map pay).sum := by
  let rs := pieceRuns w J
  have t := net_telescope rs
  have sums := sum_charge_slack (xs := steps rs) pid (steps rs)
    (fun _ hs => local_account hJ hs _ _)
  have size := widths_eq_length rs
  have rec := (runsFrom_tiling ((w.drop J.start).take J.size) J.start).reconstruct
  change rs.flatMap Run.word = _ at rec
  have bound := piece_bounded hJ
  change J.start + J.size ≤ w.length at bound
  rw [rec, List.length_take_of_le (by simp; omega)] at size
  change _ = 14 - phi (longest rs) - ((steps rs).map slack).sum +
    (((steps rs).filterMap (Step.charge pid (steps rs))).map pay).sum
  omega

end ZiminF37.L4
