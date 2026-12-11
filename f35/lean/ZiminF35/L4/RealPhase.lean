import ZiminF35.L4.Phases

namespace ZiminF35.L4
open L3

theorem next_phase {w k a b} (ha : a ∈ members w k) (hb : b ∈ members w k)
    (rank : k.rank = 3) (index : b.runId = a.runId+1) :
    (address (key b)).1 = (address (key a)).1 + 1 := by
  obtain ⟨x⟩ := scan_origin (mem_members.mp ha).1
  obtain ⟨y⟩ := scan_origin (mem_members.mp hb).1
  have hc := (mem_members.mp hb).2.trans (mem_members.mp ha).2.symm
  have ord := chain_order (mem_members.mp ha).1 (mem_members.mp hb).1 hc
  change phaseOf (key b).order (key b).outer = phaseOf (key a).order (key a).outer + 1
  rw [ord,key_outer x,key_outer y]
  have shift := shift_window x y hc index
  have len := (member_rank ha).trans rank
  match hx : a.internal with
  | [u,v,t] =>
    rw [hx] at shift
    have old := (List.cons.inj shift).1
    have dist := x.distinct
    rw [hx] at dist
    have E := (phase_table x.old.letter u.letter v.letter t.letter dist).2.1
    have keyOrder : (key a).order = cycle [x.old.letter,u.letter,v.letter,t.letter] := by
      simp [Mark.order,Mark.letters,key,x.label_eq,hx,block]
    simpa only [keyOrder,old] using E
  | [] | [_] | [_,_] | _ :: _ :: _ :: _ :: _ => simp [hx] at len

/-- All chains use the same phase convention for an order. The first charge
contributes its own offset; arithmetic in Fin 4 advances modulo four. -/
theorem phase_at {w k g} (hk : k ∈ chains w 3) (hg : g ∈ members w k)
    (ig : g.runId = k.first) (t : Nat) :
    ∀ a ∈ members w k, a.runId = k.first+t →
      (address (key a)).1 = (address (key g)).1 + (t : Fin 4) := by
  induction t with
  | zero =>
    intro a ha idx
    have eq := eq_at_index (mem_members.mp ha).1 (mem_members.mp hg).1
      ((mem_members.mp ha).2.trans (mem_members.mp hg).2.symm) (by omega)
    subst a
    apply Fin.ext
    change (address (key g)).1.val = ((address (key g)).1.val + 0) % 4
    have bound := (address (key g)).1.isLt
    omega
  | succ t ih =>
    intro a ha idx
    obtain ⟨x⟩ := scan_origin (mem_members.mp ha).1
    have hi := x.maximal_chain.right
    rw [(mem_members.mp ha).2] at hi
    obtain ⟨b,hb,bi⟩ := member_at hk (i:=k.first+t) (by omega) (by omega)
    rw [next_phase hb ha (chain_data hk).1 (by omega),ih b hb bi]
    apply Fin.ext
    change (((address (key g)).1.val + t % 4) % 4 + 1) % 4 =
      ((address (key g)).1.val + (t+1) % 4) % 4
    omega

theorem member_count {w k r} (hk : k ∈ chains w r) :
    (members w k).card = k.last + 1 - k.first := by
  have eq : (members w k).image Charge.runId = Finset.Icc k.first k.last := by
    ext j
    constructor
    · intro h
      obtain ⟨a,ha,rfl⟩ := Finset.mem_image.mp h
      obtain ⟨x⟩ := scan_origin (mem_members.mp ha).1
      exact Finset.mem_Icc.mpr ((mem_members.mp ha).2 ▸ ⟨x.maximal_chain.left,x.maximal_chain.right⟩)
    · intro h
      obtain ⟨l,u⟩ := Finset.mem_Icc.mp h
      exact Finset.mem_image.mpr (member_at hk l u)
  have inj : Set.InjOn Charge.runId (members w k) := fun _ ha _ hb e =>
    eq_at_index (mem_members.mp ha).1 (mem_members.mp hb).1
      ((mem_members.mp ha).2.trans (mem_members.mp hb).2.symm) e
  simpa only [Finset.card_image_of_injOn inj,Nat.card_Icc] using congrArg Finset.card eq

end ZiminF35.L4
