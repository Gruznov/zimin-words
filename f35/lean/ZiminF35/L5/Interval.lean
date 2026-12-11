import ZiminF35.L5.Window

namespace ZiminF35.L5
open L3 L4

private def RankAt (rs : List Run) (i : Nat) := ∃ s, (steps rs)[i]? = some s ∧ s.rank=3
private theorem rank_range {rs j} (h : RankAt rs j) : 4 ≤ j ∧ j < rs.length := by
  obtain ⟨_,m⟩ := window_rank.mp h; exact window_range m
private theorem rank_opposite {rs ss j} (H : Mirror rs ss) (h : RankAt rs j) : RankAt ss (rs.length+3-j) := by
  obtain ⟨m,M⟩ := window_rank.mp h; exact window_rank.mpr ⟨_,mirror_window H M⟩

theorem maximal_reverse {rs ss i lo hi} (H : Mirror rs ss) (C : MaximalRankAt (steps rs) 3 i lo hi) :
    let n := rs.length
    MaximalRankAt (steps ss) 3 (n+3-i) (n+3-hi) (n+3-lo) := by
  dsimp only
  have low := C.left; have high := C.right; have E := H.length_eq
  have start := rank_range (C.members lo (by omega) (by omega))
  have finish := rank_range (C.members hi (by omega) (by omega))
  refine ⟨by omega,by omega,?_,?_,?_⟩
  · intro j hj hj'
    have other := rank_opposite H (C.members (rs.length+3-j) (by omega) (by omega))
    rwa [show rs.length+3-(rs.length+3-j)=j by omega] at other
  · intro j eq t st h
    have B : RankAt ss j := ⟨t,st,h⟩
    have lim := rank_range B
    obtain ⟨s,hs,r⟩ := rank_opposite H.symm B
    rw [show ss.length+3-j=hi+1 by omega] at hs
    exact C.after s hs r
  · intro t st h
    have B : RankAt ss (rs.length+3-lo+1) := ⟨t,st,h⟩
    have lim := rank_range B
    obtain ⟨s,hs,r⟩ := rank_opposite H.symm B
    apply C.before _ (by omega) s hs r

def runCount (w : List Letter) (pid : Nat) := (((pieces w)[pid]?).map (fun J => (pieceRuns w J).length)).getD 0

def opposite (w : List Letter) (k : ChainId) : ChainId :=
  let n := runCount w k.pieceId
  ⟨(pieces w).length-1-k.pieceId,3,n+3-k.last,n+3-k.first⟩

theorem opposite_member {w k} (hk : k ∈ chains w 3) {a} (ha : a ∈ members w k) :
    ∃ b ∈ members w.reverse (opposite w k), b.runId=runCount w k.pieceId+3-a.runId ∧ key b=reflectMark (key a) := by
  obtain ⟨hm,rfl⟩ := mem_members.mp ha
  obtain ⟨o⟩ := scan_origin hm
  have rank := (chain_fields o).2.symm.trans (chain_data hk).1
  have pid := (chain_fields o).1
  obtain ⟨K,hK,H⟩ := piece_mirror o.piece_at
  have mw := mirror_window H (charge_window o rank)
  obtain ⟨b,hb,bpid,bidx,rb,keyb⟩ := window_charge hK mw
  obtain ⟨q⟩ := scan_origin hb
  have same : q.piece=K := Option.some.inj (q.piece_at.symm.trans (bpid ▸ hK))
  have C := o.maximal_chain; rw [rank] at C
  have D := q.maximal_chain; rw [same,rb,bidx] at D
  obtain ⟨fst,lst⟩ := D.unique (maximal_reverse H C)
  have n : runCount w a.chain.pieceId = (pieceRuns w o.piece).length := by simp [runCount,pid,o.piece_at]
  have cid : b.chain = opposite w a.chain := by
    have p := (chain_fields q).1.trans bpid; have r := (chain_fields q).2.trans rb
    unfold opposite
    rw [n,pid]
    have mk (z : ChainId) : z = ⟨z.pieceId,z.rank,z.first,z.last⟩ := rfl
    exact (mk b.chain).trans (by rw [p,r,fst,lst])
  exact ⟨b,mem_members.mpr ⟨hb,cid⟩,by simpa [n] using bidx,keyb⟩

theorem opposite_chain {w k} (hk : k ∈ chains w 3) : opposite w k ∈ chains w.reverse 3 := by
  obtain ⟨a,ha⟩ := (chain_data hk).2
  obtain ⟨b,hb,_⟩ := opposite_member hk ha
  obtain ⟨hs,he⟩ := mem_members.mp hb
  exact Finset.mem_image.mpr ⟨b,mem_row.mpr ⟨hs,(member_rank hb).trans rfl⟩,he⟩

theorem opposite_twice {w k} (hk : k ∈ chains w 3) : opposite w.reverse (opposite w k)=k := by
  obtain ⟨a,ha⟩ := (chain_data hk).2
  obtain ⟨hm,rfl⟩ := mem_members.mp ha
  obtain ⟨o⟩ := scan_origin hm
  have pid := (chain_fields o).1
  obtain ⟨K,hK,H⟩ := piece_mirror o.piece_at
  have C := o.maximal_chain
  have rank := (chain_data hk).1
  rw [(chain_fields o).2.symm.trans rank] at C
  have bounds := rank_range (C.members a.chain.last (le_trans C.left C.right) (by rfl))
  have lo := C.left; have hi := C.right
  have fit := (List.getElem?_eq_some_iff.mp o.piece_at).1
  have n := H.length_eq
  have n₁ : runCount w a.chain.pieceId = (pieceRuns w o.piece).length := by simp [runCount,pid,o.piece_at]
  have n₂ : runCount w.reverse (opposite w a.chain).pieceId = (pieceRuns w o.piece).length := by simp [runCount,opposite,pid,hK,n]
  unfold opposite at *
  simp only [n₁,n₂,pieces_reverse_length]
  have ar (k : ChainId) (j r g h : Nat) (p : j=k.pieceId) (t : r=k.rank) (f : g=k.first) (l : h=k.last) : (⟨j,r,g,h⟩ : ChainId) = k := by cases k; simp_all
  apply ar <;> dsimp at * <;> omega

end ZiminF35.L5
