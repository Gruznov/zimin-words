import ZiminF35.L4.Prices

namespace ZiminF35.L4
open L3

theorem same_piece_index {w a b} (x : ChargeOrigin w a) (y : ChargeOrigin w b)
    (hc : a.chain = b.chain) : x.piece = y.piece := by
  have hp := (chain_fields x).1.symm.trans ((congrArg ChainId.pieceId hc).trans (chain_fields y).1)
  have e := x.piece_at
  rw [hp,y.piece_at] at e
  exact (Option.some.inj e).symm

theorem eq_at_index {w a b} (ha : a ∈ scan w) (hb : b ∈ scan w)
    (hc : a.chain = b.chain) (hi : a.runId = b.runId) : a = b := by
  obtain ⟨x⟩ := scan_origin ha
  obtain ⟨y⟩ := scan_origin hb
  have step := x.step_at
  rw [same_piece_index x y hc,hi,y.step_at] at step
  have eq := congrArg Step.closing (Option.some.inj step)
  apply charge_eq_of_finalPos ha hb
  rw [x.final_eq,y.final_eq,show x.closing = y.closing from eq.symm]

theorem chain_at {w a} (ha : a ∈ scan w) {j : Nat} (lo : a.chain.first ≤ j)
    (hi : j ≤ a.chain.last) : ∃ b ∈ scan w, b.chain = a.chain ∧ b.runId = j := by
  obtain ⟨x⟩ := scan_origin ha
  have H := x.maximal_chain
  obtain ⟨s,hs,rank⟩ := H.members j lo hi
  have smem := List.mem_of_getElem? hs
  have sid : s.runId = j := by
    obtain ⟨h,e⟩ := List.getElem?_eq_some_iff.mp hs
    simp [← e,steps]
  cases he : s.transition with
  | first | newLetter => have := x.rank_bounds; simp [Step.rank,he] at rank; omega
  | ret old mid =>
    have len : mid.length = a.internal.length := by simpa [Step.rank,he] using rank
    obtain ⟨b,hb,pid,rid,_,midEq,_⟩ := every_return_charged x.piece_at smem he
    have pos := rid.trans sid
    obtain ⟨y⟩ := scan_origin hb
    have eqJ : y.piece = x.piece := by
      have e := y.piece_at
      rw [pid,x.piece_at] at e
      exact (Option.some.inj e).symm
    have K := y.maximal_chain
    rw [eqJ,midEq,len,pos] at K
    have both := K.unique ⟨lo,hi,H.members,H.before,H.after⟩
    have rankEq := (chain_fields y).2.trans ((congrArg List.length midEq).trans (len.trans (chain_fields x).2.symm))
    have pEq := (chain_fields y).1.trans (pid.trans (chain_fields x).1.symm)
    have ext {u v : ChainId} (hp : u.pieceId = v.pieceId) (hr : u.rank = v.rank)
        (hl : u.first = v.first) (hh : u.last = v.last) : u = v := by
      cases u; cases v; simp_all
    exact ⟨b,hb, ext pEq rankEq both.1 both.2,pos⟩

theorem shift_window {w a b} (x : ChargeOrigin w a) (y : ChargeOrigin w b)
    (hc : b.chain = a.chain) (hj : b.runId = a.runId + 1) :
    y.old :: b.internal = a.internal ++ [x.closing] := by
  have len := (chain_fields y).2.symm.trans ((congrArg ChainId.rank hc).trans (chain_fields x).2)
  have ix := x.run_id
  have iy := y.run_id
  have pr : y.pre.length = (x.pre ++ [x.old]).length := by simp; omega
  have eq := x.layout.symm.trans ((congrArg (pieceRuns w) (same_piece_index x y hc.symm)).trans y.layout)
  have eq' : (x.pre ++ [x.old]) ++ (a.internal ++ x.closing :: x.post) =
      y.pre ++ (y.old :: (b.internal ++ y.closing :: y.post)) := by simpa [List.append_assoc] using eq
  have preEq := congrArg (List.take y.pre.length) eq'
  simp only [pr, List.take_left] at preEq
  rw [← pr,List.take_left] at preEq
  rw [preEq,List.append_right_inj] at eq'
  have eq'' : (a.internal ++ [x.closing]) ++ x.post =
      (y.old :: b.internal) ++ (y.closing :: y.post) := by simpa [List.append_assoc] using eq'
  have n : (a.internal ++ [x.closing]).length = (y.old :: b.internal).length := by simp [len]
  have take := congrArg (List.take (y.old :: b.internal).length) eq''.symm
  rw [List.take_left, ← n, List.take_left] at take
  exact take

theorem cycle_shift (u : Letter) (xs : List Letter) (h : xs.length ≤ 4) :
    cycle (xs ++ [u]) = cycle (u :: xs) := by
  match xs with
  | [] => rfl
  | [_] | [_,_] | [_,_,_] | [_,_,_,_] => simp [cycle, min_comm, min_left_comm, min_assoc]
  | _ :: _ :: _ :: _ :: _ :: _ => simp at h

theorem adjacent_order {w a b} (ha : a ∈ scan w) (hb : b ∈ scan w)
    (hc : b.chain = a.chain) (hj : b.runId = a.runId + 1) :
    (key b).order = (key a).order := by
  obtain ⟨x⟩ := scan_origin ha
  obtain ⟨y⟩ := scan_origin hb
  have e := congrArg (List.map Run.letter) (shift_window x y hc hj)
  simp only [List.map_cons,List.map_append,List.map_nil,← x.letter_eq] at e
  have letter {q : Charge} (z : ChargeOrigin w q) :
      (key q).letters = z.old.letter :: q.internal.map Run.letter := by
    simp [Mark.letters,key_outer z,key, z.label_eq,block,Function.comp_def,List.map_map]
  rw [Mark.order,Mark.order,letter x,letter y,e]
  exact cycle_shift _ _ (by simpa using x.rank_bounds.2)

theorem chain_order {w a b} (ha : a ∈ scan w) (hb : b ∈ scan w) (hc : b.chain = a.chain) :
    (key b).order = (key a).order := by
  obtain ⟨x⟩ := scan_origin ha
  obtain ⟨y⟩ := scan_origin hb
  obtain ⟨g,hg,hcG,hidx⟩ := chain_at ha (j := a.chain.first) (Nat.le_refl _) (le_trans x.maximal_chain.left x.maximal_chain.right)
  have all (n : Nat) : ∀ c ∈ scan w, c.chain = a.chain → c.runId = a.chain.first+n →
      (key c).order = (key g).order := by
    induction n with
    | zero =>
      intro c hm H i
      rw [eq_at_index hm hg (H.trans hcG.symm) (by omega)]
    | succ n ih =>
      intro c hm H i
      obtain ⟨z⟩ := scan_origin hm
      have hi := z.maximal_chain.right
      rw [H] at hi
      obtain ⟨d,hd,dh,di⟩ := chain_at ha (j := a.chain.first+n) (by omega) (by omega)
      exact (adjacent_order hd hm (H.trans dh.symm) (by omega)).trans (ih d hd dh di)
  have low := y.maximal_chain.left
  rw [hc] at low
  exact (all (b.runId-a.chain.first) b hb hc (by omega)).trans
    (all (a.runId-a.chain.first) a ha rfl (by have := x.maximal_chain.left; omega)).symm

theorem key_repeat {w} (hw : Free 3 w) {a b : Charge} (ha : a ∈ scan w) (hb : b ∈ scan w)
    (hm : key a = key b) :
    a = b ∨ (a.chain = b.chain ∧ (b.runId = a.runId+a.internal.length+1 ∨
                                      a.runId = b.runId+b.internal.length+1)) := by
  have eq := (spell_key ha).symm.trans ((congrArg Mark.spell hm).trans (spell_key hb))
  rcases lt_trichotomy a.start b.start with h | h | h
  · have H := repeat_chain hw ha hb h eq
    exact Or.inr ⟨H.1,Or.inl H.2.2.1⟩
  · exact Or.inl (charge_eq_of_label_start ha hb eq h)
  · have H := repeat_chain hw hb ha h eq.symm
    exact Or.inr ⟨H.1.symm,Or.inr H.2.2.1⟩

end ZiminF35.L4
