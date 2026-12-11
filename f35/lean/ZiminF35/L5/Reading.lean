import ZiminF35.L5.Interval

namespace ZiminF35.L5
open L3 L4

def countSteps (k : ChainId) := k.last+1-k.first

theorem chain_bounds {w k} (hk : k ∈ chains w 3) : 4 ≤ k.first ∧ k.first ≤ k.last ∧ k.last < runCount w k.pieceId := by
  obtain ⟨a,ha⟩ := (chain_data hk).2
  obtain ⟨hs,rfl⟩ := mem_members.mp ha
  obtain ⟨o⟩ := scan_origin hs
  have C := o.maximal_chain; rw [(chain_fields o).2.symm.trans (chain_data hk).1] at C
  have le := le_trans C.left C.right
  obtain ⟨_,l⟩ := window_rank.mp (C.members _ (by rfl) le)
  obtain ⟨_,h⟩ := window_rank.mp (C.members _ le (by rfl))
  exact ⟨(window_range l).1,le,by simpa [runCount,(chain_fields o).1,o.piece_at] using (window_range h).2⟩

theorem opposite_count {w k} (hk : k ∈ chains w 3) : countSteps (opposite w k) = countSteps k := by
  have b := chain_bounds hk; simp only [opposite,countSteps]; omega

private def blank : Charge := ⟨0,0,0,0,[],[],[],⟨0,0,0,0⟩⟩
def read (w : List Letter) (k : ChainId) (i : Nat) := ((scan w).find? fun a => a.chain == k && a.runId == k.first+i).getD blank
def charges (w : List Letter) (k : ChainId) := (List.range (countSteps k)).map (read w k)
def marksIn (w : List Letter) (k : ChainId) := (charges w k).map key

theorem read_at {w k} (hk : k ∈ chains w 3) {i} (hi : i < countSteps k) :
    read w k i ∈ members w k ∧ (read w k i).runId=k.first+i := by
  obtain ⟨a,ha,ix⟩ := member_at hk (i:=k.first+i) (by omega) (by unfold countSteps at hi; omega)
  have pred : (a.chain == k && a.runId == k.first+i) = true := by simp [(mem_members.mp ha).2,ix]
  unfold read
  cases e : (scan w).find? (fun a => a.chain == k && a.runId == k.first+i) with
  | none => exact ((List.find?_eq_none.mp e) a (mem_members.mp ha).1 pred).elim
  | some b =>
    have hb := List.find?_some e
    simp only [Bool.and_eq_true,beq_iff_eq] at hb
    exact ⟨mem_members.mpr ⟨List.mem_of_find?_eq_some e,hb.1⟩,hb.2⟩

theorem read_unique {w k} (hk : k ∈ chains w 3) {a} (ha : a ∈ members w k) {i} (hi : i < countSteps k) (ix : a.runId=k.first+i) : read w k i=a := by
  have A := read_at hk hi
  exact eq_at_index (mem_members.mp A.1).1 (mem_members.mp ha).1 ((mem_members.mp A.1).2.trans (mem_members.mp ha).2.symm) (A.2.trans ix.symm)

@[simp] theorem marksIn_length (w k) : (marksIn w k).length=countSteps k := by simp [marksIn,charges]
@[simp] theorem mark_at {w k i} (h : i < (marksIn w k).length) : (marksIn w k)[i]=key (read w k i) := by simp [marksIn,charges]

theorem charges_set {w k} (hk : k ∈ chains w 3) : (charges w k).toFinset = members w k := by
  ext a
  simp only [charges,List.mem_toFinset,List.mem_map,List.mem_range]
  constructor
  · rintro ⟨i,hi,rfl⟩; exact (read_at hk hi).1
  · intro ha
    obtain ⟨o⟩ := scan_origin (mem_members.mp ha).1
    have L := o.maximal_chain.left; have H := o.maximal_chain.right
    rw [(mem_members.mp ha).2] at L H
    exact ⟨a.runId-k.first,by unfold countSteps; omega,read_unique hk ha (by unfold countSteps; omega) (by omega)⟩

theorem charges_nodup {w k} (hk : k ∈ chains w 3) : (charges w k).Nodup := by
  apply (Multiset.toFinset_card_eq_card_iff_nodup (m:=(charges w k : Multiset Charge))).mp
  change (charges w k).toFinset.card = (charges w k).length
  rw [charges_set hk,member_count hk]; simp [charges,countSteps]

theorem marks_set {w k} (hk : k ∈ chains w 3) : (marksIn w k).toFinset = used w k := by
  unfold used; rw [← charges_set hk]; ext; simp [marksIn]

theorem mirror_read {w k} (hk : k ∈ chains w 3) {i j} (ij : i+j+1=countSteps k) :
    key (read w.reverse (opposite w k) j) = reflectMark (key (read w k i)) := by
  have A := read_at hk (i:=i) (by omega)
  obtain ⟨b,hb,idx,keyb⟩ := opposite_member hk A.1
  have B := chain_bounds hk
  rw [read_unique (opposite_chain hk) hb (by rw [opposite_count hk]; omega) (by simp only [opposite]; unfold countSteps at ij; omega)]
  exact keyb

theorem marks_opposite {w k} (hk : k ∈ chains w 3) :
    marksIn w.reverse (opposite w k) = (marksIn w k).reverse.map reflectMark := by
  apply List.ext_getElem
  · simp [opposite_count hk]
  · intro j hj hj'
    simp only [List.getElem_map,List.getElem_reverse,mark_at]
    apply mirror_read hk
    simp only [List.length_map,List.length_reverse,marksIn_length] at hj' ⊢; omega

end ZiminF35.L5
