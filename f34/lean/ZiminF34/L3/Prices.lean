import ZiminF34.L3.Marks

namespace ZiminF34.L3
open L2

theorem chain_fields {w a} (o : ChargeOrigin w a) :
    a.chain.pieceId = a.pieceId ∧ a.chain.rank = a.internal.length := by
  rw [o.chain_eq]
  exact ⟨rfl,rfl⟩

theorem short_before {w a} (o : ChargeOrigin w a) (r : Run) (hr : r ∈ a.before) :
    0 < r.size ∧ r.size ≤ 2 := by
  apply piece_run_short o.piece_mem
  change r ∈ pieceRuns w o.piece
  rw [o.layout]
  rw [o.before_eq] at hr
  have hm := (longest_spec _).1.sublist.subset hr
  simp at hm ⊢
  aesop

theorem entry_state {w a} (o : ChargeOrigin w a) :
    a.chain.first ≤ a.runId ∧
    (a.chain.first < a.runId → a.before.length = a.internal.length + 1) := by
  have h := o.maximal_chain
  refine ⟨h.left, ?_⟩
  obtain ⟨s,hs,_,_,_,_,_,_,later⟩ :=
    chain_period_and_states h o.rank_bounds.1 a.runId h.left h.right
  rw [o.step_at] at hs
  cases hs
  exact later

theorem price_one {w a} (ha : a ∈ scan w) (h : a.internal.length = 1) :
    (1 ≤ width (key a) 0 ∧ width (key a) 0 ≤ 2) ∧
    0 < pay a ∧ pay a ≤ beta (key a) ∧
    (a.runId ≠ a.chain.first → pay a = width (key a) 0) := by
  obtain ⟨o⟩ := scan_origin ha
  obtain ⟨x,hx⟩ : ∃ x, a.internal = [x] := List.length_eq_one_iff.mp h
  have sx := o.internal_short (r := x) (by simp [hx])
  have v : width (key a) 0 = (x.size : Int) := by simp [width,key,hx,block]
  have low := entry_state o
  have hb : a.before.length ≤ 4 := o.before_eq ▸ longest_length_le_four _
  obtain ⟨pre,he⟩ := o.suffix
  have hsz : ∀ r ∈ pre, r.size ≤ 2 := fun r hr => (short_before o r (he ▸ List.mem_append_left _ hr)).2
  replace he := he.symm
  rw [hx] at he
  rw [he] at hb
  rw [he,h] at low
  simp only [List.length_append,List.length_cons,List.length_nil] at hb low
  simp only [pay, beta, hx, he, v]
  match pre with
  | [] => simp [credit,phi]; omega
  | [u] => simp [credit,phi] at *; omega
  | [u,v] =>
    have so := short_before o o.old (by simp [he])
    simp [credit,phi] at *; omega
  | _ :: _ :: _ :: _ => simp at hb

theorem price_two {w a} (ha : a ∈ scan w) (h : a.internal.length = 2) :
    (1 ≤ width (key a) 0 ∧ width (key a) 0 ≤ 2) ∧
    (1 ≤ width (key a) 1 ∧ width (key a) 1 ≤ 2) ∧
    (a.before.length = 3 ∨ a.before.length = 4) ∧
    pay a = (if a.before.length = 4 then width (key a) 0 else 0) + width (key a) 1 ∧
    (a.runId ≠ a.chain.first → a.before.length = 3) := by
  obtain ⟨o⟩ := scan_origin ha
  obtain ⟨x,y,hx⟩ : ∃ x y, a.internal = [x,y] := by
    match e : a.internal with
    | [x,y] => exact ⟨_,_,rfl⟩
    | [] | [_] | _ :: _ :: _ :: _ => simp [e] at h
  have sx := o.internal_short (r := x) (by simp [hx])
  have sy := o.internal_short (r := y) (by simp [hx])
  have low := entry_state o
  have hb : a.before.length ≤ 4 := o.before_eq ▸ longest_length_le_four _
  obtain ⟨pre,he⟩ := o.suffix
  replace he := he.symm
  rw [hx] at he
  rw [he] at hb
  rw [he,h] at low
  simp only [pay, width, key, hx, he, block]
  match pre with
  | [] | [_] => simp [credit,phi,block] at * <;> omega
  | _ :: _ :: _ => simp at hb

theorem price_three {w a} (ha : a ∈ scan w) (h : a.internal.length = 3) :
    pay a = middleWidth (key a) ∧ 0 < pay a := by
  obtain ⟨o⟩ := scan_origin ha
  have hb : a.before.length ≤ 4 := o.before_eq ▸ longest_length_le_four _
  obtain ⟨pre,he⟩ := o.suffix
  replace he := he.symm
  have hp := congrArg List.length he
  simp [h] at hp
  have H : pre = [] := List.length_eq_zero_iff.mp (by omega)
  subst pre
  match hx : a.internal with
  | [x,y,z] =>
    have sy := o.internal_short (r := y) (by simp [hx])
    simp [pay,he,hx,credit,phi,middleWidth,width,key,block]; omega
  | [] | [_] | [_,_] | _ :: _ :: _ :: _ :: _ => simp [hx] at h

end ZiminF34.L3
