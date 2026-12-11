import ZiminF35.L4.Marks

namespace ZiminF35.L4
open L3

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

theorem rank1_table {w a} (ha : a ∈ scan w) (h : a.internal.length = 1) :
    ∃ old x, a.internal = [x] ∧
      ((a.before = [old,x] ∧ pay a = x.size) ∨
       (∃ u, a.before = [u,old,x] ∧ pay a = 2 + (x.size : Int)) ∨
       (∃ u v, a.before = [u,v,old,x] ∧ pay a = 2 + (old.size : Int) + x.size) ∨
       (∃ u v q, a.before = [u,v,q,old,x] ∧ pay a = 2 + (q.size : Int) + old.size + x.size)) := by
  obtain ⟨o⟩ := scan_origin ha
  obtain ⟨pre,he⟩ := o.suffix
  have hb : a.before.length ≤ 5 := o.before_eq ▸ longest_length_le_five _
  replace he := he.symm
  match hx : a.internal with
  | [x] =>
    rw [hx] at he
    rw [he] at hb
    refine ⟨o.old,x,rfl,?_⟩
    match pre with
    | [] => left; refine ⟨he,?_⟩; simp [pay,he,hx,phi,credit]
    | [u] => right; left; refine ⟨u,he,?_⟩; simp [pay,he,hx,phi,credit]; omega
    | [u,v] => right; right; left; refine ⟨u,v,he,?_⟩; simp [pay,he,hx,phi,credit]; omega
    | [u,v,q] => right; right; right; refine ⟨u,v,q,he,?_⟩; simp [pay,he,hx,phi,credit]; omega
    | _ :: _ :: _ :: _ :: _ => simp at hb
  | [] | _ :: _ :: _ => simp [hx] at h

theorem rank2_table {w a} (ha : a ∈ scan w) (h : a.internal.length = 2) :
    ∃ old x y, a.internal = [x,y] ∧
      ((a.before = [old,x,y] ∧ pay a = y.size) ∨
       (∃ u, a.before = [u,old,x,y] ∧ pay a = (x.size : Int) + y.size) ∨
       (∃ u v, a.before = [u,v,old,x,y] ∧ pay a = (old.size : Int) + x.size + y.size)) := by
  obtain ⟨o⟩ := scan_origin ha
  obtain ⟨pre,he⟩ := o.suffix
  have hb : a.before.length ≤ 5 := o.before_eq ▸ longest_length_le_five _
  replace he := he.symm
  match hx : a.internal with
  | [x,y] =>
    rw [hx] at he
    rw [he] at hb
    refine ⟨o.old,x,y,rfl,?_⟩
    match pre with
    | [] => left; refine ⟨he,?_⟩; simp [pay,he,hx,phi,credit]
    | [u] => right; left; refine ⟨u,he,?_⟩; simp [pay,he,hx,phi,credit]; omega
    | [u,v] => right; right; refine ⟨u,v,he,?_⟩; simp [pay,he,hx,phi,credit]; omega
    | _ :: _ :: _ :: _ => simp at hb
  | [] | [_] | _ :: _ :: _ :: _ => simp [hx] at h

theorem rank3_table {w a} (ha : a ∈ scan w) (h : a.internal.length = 3) :
    ∃ old x y z, a.internal = [x,y,z] ∧
      ((a.before = [old,x,y,z] ∧ pay a = y.size) ∨
       (∃ u, a.before = [u,old,x,y,z] ∧ pay a = (x.size : Int) + y.size)) := by
  obtain ⟨o⟩ := scan_origin ha
  obtain ⟨pre,he⟩ := o.suffix
  have hb : a.before.length ≤ 5 := o.before_eq ▸ longest_length_le_five _
  replace he := he.symm
  match hx : a.internal with
  | [x,y,z] =>
    rw [hx] at he
    rw [he] at hb
    refine ⟨o.old,x,y,z,rfl,?_⟩
    match pre with
    | [] => left; refine ⟨he,?_⟩; simp [pay,he,hx,phi,credit]
    | [u] => right; refine ⟨u,he,?_⟩; simp [pay,he,hx,phi,credit]; omega
    | _ :: _ :: _ => simp at hb
  | [] | [_] | [_,_] | _ :: _ :: _ :: _ :: _ => simp [hx] at h

theorem rank4_table {w a} (ha : a ∈ scan w) (h : a.internal.length = 4) :
    ∃ old x y z t, a.internal = [x,y,z,t] ∧
      ((a.before = [old,x,y,z,t] ∧ pay a = y.size)) := by
  obtain ⟨o⟩ := scan_origin ha
  obtain ⟨pre,he⟩ := o.suffix
  have hb : a.before.length ≤ 5 := o.before_eq ▸ longest_length_le_five _
  replace he := he.symm
  match hx : a.internal with
  | [x,y,z,t] =>
    rw [hx] at he
    rw [he] at hb
    refine ⟨o.old,x,y,z,t,rfl,?_⟩
    match pre with
    | [] => refine ⟨he,?_⟩; simp [pay,he,hx,phi,credit]
    | _ :: _ => simp at hb
  | [] | [_] | [_,_] | [_,_,_] | _ :: _ :: _ :: _ :: _ :: _ => simp [hx] at h

end ZiminF35.L4
