import ZiminF38.L4.Potential

/-!
# L4 · exact telescoping on one piece
The list arguments follow F37. Here the potential starts at zero and
is subtracted at the end. Both piece and run indices are kept.
-/
namespace ZiminF38.L4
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

theorem net_telescope (rs : List Run) :
    ((steps rs).map net).sum = 3 * widths rs - potential (longest rs) := by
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
    change _ + (3 * (r.size : Int) + potential (longest rs) - _) = _
    simp [widths]; omega

private theorem sum_charge_slack (w : List Letter) {xs : List Step} (pid : Nat) (all : List Step)
    (h : ∀ s ∈ xs, net s = ((s.charge pid all).map (pay w)).getD 0 - slack s) :
    (xs.map net).sum =
      ((xs.filterMap (Step.charge pid all)).map (pay w)).sum - (xs.map slack).sum := by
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

def terminal (w : List Letter) (J : Span) : Int := potential (longest (pieceRuns w J))

def pieceSlack (w : List Letter) (J : Span) : Int := ((steps (pieceRuns w J)).map slack).sum

theorem piece_balance {w : List Letter} {J : Span} {pid : Nat}
    (hj : (pieces w)[pid]? = some J) :
    3 * (J.size : Int) =
      terminal w J - pieceSlack w J + ((pieceCharges w pid J).map (pay w)).sum := by
  let rs := pieceRuns w J
  have t := net_telescope rs
  have sums := sum_charge_slack w (xs := steps rs) pid (steps rs)
    (fun _ hs => local_account hj hs _)
  have size := widths_eq_length rs
  have rec := (runsFrom_tiling ((w.drop J.start).take J.size) J.start).reconstruct
  change rs.flatMap Run.word = _ at rec
  have bound := piece_bounded (List.mem_of_getElem? hj)
  change J.start + J.size ≤ w.length at bound
  rw [rec, List.length_take_of_le (by simp; omega)] at size
  change _ = potential (longest rs) - ((steps rs).map slack).sum +
    (((steps rs).filterMap (Step.charge pid (steps rs))).map (pay w)).sum
  omega

end ZiminF38.L4
