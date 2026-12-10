import ZiminF34.L2.ChainStructure
import ZiminF34.L2.ChainAlignment
import ZiminF34.L2.RepeatPiece

namespace ZiminF34.L2

def ChargeOrigin.step {w a} (o : ChargeOrigin w a) : Step :=
  ⟨a.runId, o.closing, a.before, .ret o.old a.internal⟩

/-- Two charges of the same word belong to the same maximal chain of the same
piece. Their closing indices differ by the period of that chain; all the
corresponding interior lengths agree. This statement includes rank three. -/
theorem repeat_chain {w : List Letter} (hw : Free 3 w) {a b : Charge}
    (ha : a ∈ scan w) (hb : b ∈ scan w) (hs : a.start < b.start)
    (hm : a.label = b.label) :
    a.chain = b.chain ∧ a.pieceId = b.pieceId ∧
    b.runId = a.runId + a.internal.length + 1 ∧
    b.internal.map (fun x => x.size) = a.internal.map (fun x => x.size) := by
  obtain ⟨X⟩ := scan_origin ha
  obtain ⟨Y⟩ := scan_origin hb
  have hp := repeat_same_piece hw ha hb hs hm
  have hJ : X.piece = Y.piece := by
    have H := X.piece_at
    rw [hp, Y.piece_at] at H
    exact (Option.some.inj H).symm
  have e := hm
  rw [X.label_eq, Y.label_eq] at e
  obtain ⟨same, body⟩ := List.cons.inj e
  have ends : X.closing.letter = Y.closing.letter := by
    simpa only [← X.letter_eq, ← Y.letter_eq] using same
  rw [ends, List.append_left_inj] at body
  obtain ⟨letters, sizes⟩ := internal_shape_unique
    (xs := a.internal) (ys := b.internal)
    (List.nodup_cons.mp X.distinct).2 (List.nodup_cons.mp Y.distinct).2
    (fun x hx => (X.internal_short hx).1) (fun y hy => (Y.internal_short hy).1) body
  have len : a.internal.length = b.internal.length := by simpa using congrArg List.length letters
  obtain ⟨_, pre, post⟩ := origins_align X Y hJ (repeat_touching hw ha hb hs hm)
    (X.letter_eq.symm.trans same)
  have ids : b.runId = a.runId + a.internal.length + 1 := by
    rw [X.run_id, Y.run_id, pre, List.length_append, List.length_cons]
    omega
  refine ⟨?_, hp, ids, sizes.symm⟩
  let L := a.internal ++ [X.closing]
  let R := b.internal ++ [Y.closing]
  let P := X.pre ++ [X.old]
  let T := Y.post
  have layout : pieceRuns w X.piece = P ++ L ++ R ++ T := by
    rw [X.layout,post]
    simp [P,L,R,T,List.append_assoc]
  have equalL : L.map Run.letter = R.map Run.letter := by simp [L,R,letters,ends]
  have nod : Distinct L := by
    have h := distinct_rotate (xs := [X.old]) (ys := a.internal) X.distinct
    simpa only [L, Distinct, List.map_append, List.map_cons, List.map_nil, X.letter_eq] using h
  have Hx := X.step_at
  have Hy := Y.step_at
  rw [← hJ] at Hy
  rw [X.chain_eq,Y.chain_eq,← hp,← hJ]
  apply chainFor_eq_of_interval (s := X.step) (t := Y.step) a.pieceId Hx Hy
  · change a.runId ≤ b.runId
    omega
  intro i lo hi s hs'
  change a.runId ≤ i at lo
  change i ≤ b.runId at hi
  change s.rank = a.internal.length
  by_cases h : i = a.runId
  · subst i
    rw [Hx] at hs'
    cases hs'
    rfl
  · let k := i - (a.runId + 1)
    have lenL : L.length = a.internal.length+1 := by simp [L]
    have lenR : R.length = b.internal.length+1 := by simp [R]
    have lenP : P.length = X.pre.length+1 := by simp [P]
    have pos := X.run_id
    have ix : P.length+L.length+k = i := by dsimp [k]; omega
    have hk : k < R.length := by dsimp [k]; omega
    rw [layout, ← ix] at hs'
    have hstep := rank_on_second_copy P T nod equalL hk hs'
    omega

end ZiminF34.L2
