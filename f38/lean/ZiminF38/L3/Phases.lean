import ZiminF38.L3.Interface

/-!
# One period of actual widths at a repeated charge

For a repeat of rank r, index the p = r + 1 consecutive closing runs starting
at the earlier charge by 0,...,r. Window t omits run t, so its first width
is the one at (t + 1) mod p. The old opening and the final closing run may
have different widths. Neither is used to infer the width at phase zero.
-/
namespace ZiminF38.L3

/-- The scan indices, actual runs and widths all refer to one piece.
The p chosen charges have distinct labels, and the next charge is b. -/
def CyclicPhases (w : List Letter) (a b : Charge) : Prop :=
  let p := a.internal.length + 1
  ∃ (J : Span) (i : Nat) (phase : Fin p → Charge) (u : List Nat),
    (pieces w)[a.pieceId]? = some J ∧
    u = (((pieceRuns w J).drop a.runId).take p).map (fun r => r.size) ∧
    u.length = p ∧ (∀ d ∈ u, 1 ≤ d ∧ d ≤ 2) ∧
    phase ⟨0, Nat.zero_lt_succ _⟩ = a ∧ (scan w)[i+p]? = some b ∧
    Function.Injective (fun t => (phase t).label) ∧
    ∀ t, (scan w)[i+t.val]? = some (phase t) ∧ phase t ∈ scan w ∧
      (phase t).chain = a.chain ∧ (phase t).pieceId = a.pieceId ∧
      (phase t).runId = a.runId + t.val ∧ (phase t).internal.length = a.internal.length ∧
      ∀ j, j < a.internal.length →
        ((phase t).internal.map (fun r => r.size))[j]? = u[(t.val+j+1) % p]?

/-- A charge reads the runs immediately preceding its own closing index. -/
private theorem internal_index {w : List Letter} {a : Charge} (ha : a ∈ scan w)
    {J : Span} (hJ : (pieces w)[a.pieceId]? = some J) {j : Nat} (hj : j < a.internal.length) :
    (a.internal.map (fun r => r.size))[j]? =
      ((pieceRuns w J)[a.runId - a.internal.length + j]?).map (fun r => r.size) := by
  obtain ⟨x⟩ := scan_origin ha
  have eq : J = x.piece := Option.some.inj (hJ.symm.trans x.piece_at)
  let pre := x.pre ++ [x.old]
  have layout : pieceRuns w J = pre ++ (a.internal ++ x.closing :: x.post) := by
    simp [eq, x.layout, pre, List.append_assoc]
  have pos : a.runId - a.internal.length = pre.length := by
    simp [pre, x.run_id]
  rw [List.getElem?_map, layout, pos, List.getElem?_append_right (by omega),
    Nat.add_sub_cancel_left, List.getElem?_append_left hj]

/-- Every length-r window closes a different label within one period. -/
private theorem near_injective {w : List Letter} (hw : Free 3 w) {a b : Charge}
    (ha : a ∈ scan w) (hb : b ∈ scan w) (hm : a.label = b.label)
    (lo : a.runId ≤ b.runId + b.internal.length)
    (hi : b.runId ≤ a.runId + a.internal.length) : a = b := by
  rcases lt_trichotomy a.start b.start with h | h | h
  · have := (repeat_chain hw ha hb h hm).2.2.1
    omega
  · exact charge_eq_of_label_start ha hb hm h
  · have := (repeat_chain hw hb ha h hm.symm).2.2.1
    omega

/-- The p actual closing runs following the start of the repeat give a
single cyclic width tuple for all p internal windows in scan order. -/
theorem cyclic_phases {w : List Letter} (hw : Free 3 w) {a b : Charge}
    (ha : a ∈ scan w) (hb : b ∈ scan w) (hs : a.start < b.start)
    (hm : a.label = b.label) : CyclicPhases w a b := by
  obtain ⟨_, pid, dist, sizes⟩ := repeat_chain hw ha hb hs hm
  obtain ⟨i, first, last, charges⟩ := repeat_return_index hw ha hb hs hm
  obtain ⟨x⟩ := scan_origin ha
  obtain ⟨y⟩ := scan_origin hb
  let J := x.piece
  have hJ : (pieces w)[a.pieceId]? = some J := x.piece_at
  have hB : (pieces w)[b.pieceId]? = some J := by rw [← pid]; exact hJ
  have rank : b.internal.length = a.internal.length := by
    simpa using congrArg List.length sizes
  have endLt : b.runId < (pieceRuns w J).length := by
    have := (List.getElem?_eq_some_iff.mp y.step_at).1
    rw [show J = y.piece from Option.some.inj (hB.symm.trans y.piece_at)]
    simpa [steps] using this
  let p := a.internal.length + 1
  let u := (((pieceRuns w J).drop a.runId).take p).map (fun r => r.size)
  have read (d : Nat) (hd : d < p) :
      u[d]? = ((pieceRuns w J)[a.runId+d]?).map (fun r => r.size) := by
    dsimp only [u]
    rw [List.getElem?_map, List.getElem?_take_of_lt hd, List.getElem?_drop]
  have pick (t : Fin p) := charges t.val (Nat.le_of_lt t.isLt)
  choose phase atIndex mem piece idx ch using pick
  have len (t : Fin p) : (phase t).internal.length = a.internal.length := by
    rw [← (chain_fields (mem t)).2, ch t, (chain_fields ha).2]
  refine ⟨J, i, phase, u, hJ, rfl, ?_, ?_, ?_, last, ?_, ?_⟩
  · simp only [u, List.length_map, List.length_take, List.length_drop]
    exact Nat.min_eq_left (by dsimp only [p]; omega)
  · intro d hd
    obtain ⟨r, hr, rfl⟩ := List.mem_map.mp hd
    exact piece_run_short (List.mem_of_getElem? hJ) (List.mem_of_mem_drop (List.mem_of_mem_take hr))
  · have h := atIndex ⟨0, Nat.zero_lt_succ _⟩
    exact Option.some.inj (h.symm.trans first)
  · intro t s eq
    have it := idx t
    have is := idx s
    have lt := len t
    have ls := len s
    have bt : t.val < a.internal.length + 1 := t.isLt
    have bs : s.val < a.internal.length + 1 := s.isLt
    have e := near_injective hw (mem t) (mem s) eq (by omega) (by omega)
    rw [e] at it
    exact Fin.ext (by omega)
  · intro t
    refine ⟨atIndex t, mem t, ch t, piece t, idx t, len t, ?_⟩
    intro j hj
    have ht : t.val < a.internal.length + 1 := t.isLt
    have base := x.run_id
    have hC : (pieces w)[(phase t).pieceId]? = some J := by rw [piece t]; exact hJ
    rw [internal_index (mem t) hC (show j < (phase t).internal.length by rw [len t]; exact hj),
      idx t, len t]
    by_cases small : t.val + j < a.internal.length
    · have h : t.val+j+1 < p := by dsimp only [p]; omega
      rw [Nat.mod_eq_of_lt h, read _ h,
        show a.runId + t.val - a.internal.length + j =
          a.runId - a.internal.length + (t.val+j) by omega,
        ← internal_index ha hJ small, ← sizes,
        internal_index hb hB (show t.val+j < b.internal.length by omega),
        show b.runId - b.internal.length + (t.val+j) = a.runId + (t.val+j+1) by omega]
    · have le : p ≤ t.val+j+1 := by dsimp only [p]; omega
      have h : t.val+j+1-p < p := by dsimp only [p]; omega
      rw [Nat.mod_eq_sub_mod le, Nat.mod_eq_of_lt h, read _ h,
        show a.runId + t.val - a.internal.length + j = a.runId + (t.val+j+1-p) by
          dsimp only [p]; omega]

end ZiminF38.L3
