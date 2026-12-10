import ZiminF34.L5.Capacity

set_option maxRecDepth 8192

namespace ZiminF34.L5
open L2 L3

def atLetter (w : List Letter) (k : ChainId) (j : Nat) :=
  (((L4.runsAt w k)[j]?).map Run.letter).getD 0

theorem read_order_three {w k j} (hk : k ∈ chains w 3) (lo : k.first ≤ j) (hi : j ≤ k.last) :
    let l := atLetter w k
    [l (j-4),l (j-3),l (j-2),l (j-1)].Nodup ∧ l (j-4) = l j ∧
    chainOrder w k = cycle [l (j-4),l (j-3),l (j-2),l (j-1)] := by
  obtain ⟨a,ha,ix⟩ := member_at hk lo hi
  obtain ⟨o⟩ := scan_origin (mem_members.mp ha).1
  have rank := (member_rank ha).trans (chain_data hk).1
  obtain ⟨b,c,d,mid⟩ : ∃ b c d, a.internal = [b,c,d] := by
    match h : a.internal with
    | [b,c,d] => exact ⟨b,c,d,rfl⟩
    | [] | [_] | [_,_] | _ :: _ :: _ :: _ :: _ => simp [h] at rank
  have pc := o.piece_at
  rw [← (chain_fields o).1,(mem_members.mp ha).2] at pc
  have idx : j = o.pre.length+4 := by have := o.run_id; omega
  have e := chainOrder_eq hk ha
  have old := key_outer o
  have dist := o.distinct
  have re : (key a).order = cycle (o.old.letter :: a.internal.map Run.letter) := by
    simp [Mark.order,Mark.letters,old,key,block,List.map_map,Function.comp_def,o.label_eq]
  rw [re] at e
  have h0 : atLetter w k (j-4) = o.old.letter := by
    rw [show (j-4) = o.pre.length by omega]
    simp [atLetter,L4.runsAt,pc,o.layout,mid,List.getElem?_append_right]
  have h1 : atLetter w k (j-3) = b.letter := by
    rw [show (j-3) = (o.pre.length+1) by omega]
    simp [atLetter,L4.runsAt,pc,o.layout,mid,List.getElem?_append_right]
  have h2 : atLetter w k (j-2) = c.letter := by
    rw [show (j-2) = (o.pre.length+2) by omega]
    simp [atLetter,L4.runsAt,pc,o.layout,mid,List.getElem?_append_right]
  have h3 : atLetter w k (j-1) = d.letter := by
    rw [show (j-1) = (o.pre.length+3) by omega]
    simp [atLetter,L4.runsAt,pc,o.layout,mid,List.getElem?_append_right]
  have h4 : atLetter w k j = o.closing.letter := by
    rw [show j = (o.pre.length+4) by omega]
    simp [atLetter,L4.runsAt,pc,o.layout,mid,List.getElem?_append_right]
  dsimp only
  rw [h0,h1,h2,h3,h4]
  exact ⟨by simpa [Distinct,mid] using dist,o.letter_eq,by simpa [mid] using e⟩

theorem read_order_two {w k j} (hk : k ∈ chains w 2) (lo : k.first ≤ j) (hi : j ≤ k.last) :
    let l := atLetter w k
    chainOrder w k = cycle [l (j-3),l (j-2),l (j-1)] ∧
    chainOrder w k = cycle [l (j-2),l (j-1),l j] := by
  obtain ⟨a,ha,ix⟩ := member_at hk lo hi
  obtain ⟨o⟩ := scan_origin (mem_members.mp ha).1
  have rank := (member_rank ha).trans (chain_data hk).1
  obtain ⟨b,c,mid⟩ : ∃ b c, a.internal = [b,c] := by
    match h : a.internal with
    | [b,c] => exact ⟨b,c,rfl⟩
    | [] | [_] | _ :: _ :: _ :: _ => simp [h] at rank
  have pc := o.piece_at
  rw [← (chain_fields o).1,(mem_members.mp ha).2] at pc
  have idx : j = o.pre.length+3 := by have := o.run_id; omega
  have e := chainOrder_eq hk ha
  have old := key_outer o
  have re : (key a).order = cycle [o.old.letter,b.letter,c.letter] := by
    simp [Mark.order,Mark.letters,old,key,mid,block,o.label_eq]
  have h0 : atLetter w k (j-3) = o.old.letter := by
    rw [show (j-3) = o.pre.length by omega]
    simp [atLetter,L4.runsAt,pc,o.layout,mid,List.getElem?_append_right]
  have h1 : atLetter w k (j-2) = b.letter := by
    rw [show (j-2) = (o.pre.length+1) by omega]
    simp [atLetter,L4.runsAt,pc,o.layout,mid,List.getElem?_append_right]
  have h2 : atLetter w k (j-1) = c.letter := by
    rw [show (j-1) = (o.pre.length+2) by omega]
    simp [atLetter,L4.runsAt,pc,o.layout,mid,List.getElem?_append_right]
  have h3 : atLetter w k j = o.closing.letter := by
    rw [show j = (o.pre.length+3) by omega]
    simp [atLetter,L4.runsAt,pc,o.layout,mid,List.getElem?_append_right]
  dsimp only
  rw [h0,h1,h2,h3,← o.letter_eq,e,re]
  exact ⟨rfl,(cycle_shift o.old.letter [b.letter,c.letter] (by simp)).symm⟩

private theorem oriented_deletion : ∀ a b c d : Letter, [a,b,c,d].Nodup →
    hostAt (cycle [a,b,c,d]) b = cycle [a,b,c] ∧
    hostAt (cycle [a,b,c,d]) c = cycle [b,c,d] := by decide +kernel

theorem host_address {w : List Letter} (_hw : Free 3 w) {a t : EndId}
    (ha : a ∈ shortEnds w) (ht : destination w a = .inr t) :
    chainOrder w t.1 = hostAt (chainOrder w a.1) (endLetter w a) ∧
    t.1 ∈ tripleChains w (chainOrder w t.1) := by
  obtain ⟨k,side⟩ := a
  have hk := (Finset.mem_product.mp (Finset.mem_filter.mp ha).1).1
  change k ∈ chains w 3 at hk
  have H := attached_chain hk ht
  have B := source_bounds hk
  refine ⟨?_,(chain_triple H).1⟩
  have lr := (chain_data H).2
  obtain ⟨q,hq⟩ := lr
  have span := L4.member_interval hq
  cases side with
  | entry =>
    rcases entry_destination hk with e|⟨l,e,hp,ix,_⟩ <;> rw [e] at ht <;> cases ht
    dsimp only at span H
    have host := (read_order_two H (j := l.last) (by omega) (by rfl)).2
    have eqL : atLetter w l = atLetter w k := by funext j; simp [atLetter,L4.runsAt,hp]
    have win := read_order_three hk (j := k.first) (by rfl) B.2.1
    dsimp only at win host ⊢
    rw [eqL,ix] at host
    change chainOrder w l = hostAt (chainOrder w k) (atLetter w k (k.first-3))
    rw [win.2.2,(oriented_deletion _ _ _ _ win.1).1]
    convert host using 1 <;> congr 3 <;> omega
  | exit =>
    rcases exit_destination hk with ⟨e,_⟩|⟨_,e,_⟩|⟨l,e,hp,ix,_⟩ <;> rw [e] at ht <;> cases ht
    dsimp only at span H
    have host := (read_order_two H (j := l.first) (by rfl) (by omega)).1
    have eqL : atLetter w l = atLetter w k := by funext j; simp [atLetter,L4.runsAt,hp]
    have win := read_order_three hk (j := k.last) B.2.1 (by rfl)
    dsimp only at win host ⊢
    rw [eqL,ix] at host
    let ltr := atLetter w k
    have rot := cycle_shift (ltr (k.last-4)) [ltr (k.last-3),ltr (k.last-2),ltr (k.last-1)]
      (by simp)
    change chainOrder w l = hostAt (chainOrder w k) (ltr (k.last-1))
    have per : ltr (k.last-4) = ltr k.last := win.2.1
    have dist : [ltr (k.last-3),ltr (k.last-2),ltr (k.last-1),ltr k.last].Nodup := by
      have := win.1
      rw [← per]
      simpa [List.nodup_cons,List.mem_cons,ne_comm,and_assoc,and_left_comm,and_comm] using this
    have O : chainOrder w k = cycle [ltr (k.last-3),ltr (k.last-2),ltr (k.last-1),ltr k.last] := by
      rw [← per]; exact win.2.2.trans rot.symm
    rw [O,(oriented_deletion _ _ _ _ dist).2]
    convert host using 1 <;> congr 3 <;> omega

end ZiminF34.L5
