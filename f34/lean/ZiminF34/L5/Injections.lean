import ZiminF34.L5.Boundaries

set_option maxRecDepth 8192

namespace ZiminF34.L5
open L2 L3

private theorem next_first {all : List Step} {p i : Nat} {s u : Step}
    (hu : all[i]? = some u) (hs : all[i+1]? = some s) (ix : s.runId = i+1)
    (ne : u.rank ≠ s.rank) : (chainFor p all s).first = i+1 := by
  let k := chainFor p all s
  have M : MaximalRankAt all s.rank s.runId k.first k.last := chainFor_maximal p (s := s) (by rwa [ix])
  change k.first = i+1
  have l : k.first ≤ i+1 := ix ▸ M.left
  have h : i+1 ≤ k.last := ix ▸ M.right
  by_contra e
  obtain ⟨v,hv,rv⟩ := M.members i (by omega) (by omega)
  rw [hu] at hv
  cases hv
  exact ne rv

private theorem prev_last {all : List Step} {p i : Nat} {s u : Step}
    (hs : all[i]? = some s) (hu : all[i+1]? = some u) (ix : s.runId = i)
    (ne : u.rank ≠ s.rank) : (chainFor p all s).last = i := by
  let k := chainFor p all s
  have M : MaximalRankAt all s.rank s.runId k.first k.last := chainFor_maximal p (s := s) (by rwa [ix])
  change k.last = i
  have l : k.first ≤ i := ix ▸ M.left
  have h : i ≤ k.last := ix ▸ M.right
  by_contra e
  obtain ⟨v,hv,rv⟩ := M.members (i+1) (by omega) (by omega)
  rw [hu] at hv
  cases hv
  exact ne rv

theorem entry_destination {w k} (hk : k ∈ chains w 3) :
    destination w (k,.entry) = .inl (.slack k.pieceId (k.first-2)) ∨
    ∃ t, destination w (k,.entry) = .inr (t,.exit) ∧ t.pieceId = k.pieceId ∧
      t.last = k.first-2 ∧ t.rank = 2 := by
  obtain ⟨s,u,hs,hu,ue,_,_⟩ := entry_steps hk
  by_cases sr : s.rank = 2
  · have B := source_bounds hk
    have H := prev_last (p := k.pieceId) hs (u := u)
      (by simpa [show k.first-2+1=k.first-1 by omega] using hu) (step_index hs)
      (by rw [sr]; simp [Step.rank,ue])
    exact Or.inr ⟨chainFor k.pieceId (seqAt w k) s,by simp [destination,hs,sr],rfl,H,sr⟩
  · left; simp [destination,hs,sr]

theorem exit_destination {w k} (hk : k ∈ chains w 3) :
    (destination w (k,.exit) = .inl (.terminal k.pieceId) ∧
      (L4.runsAt w k).length = k.last+1) ∨
    (∃ t, destination w (k,.exit) = .inl (.one t) ∧ t.pieceId = k.pieceId ∧
      t.first = k.last+1 ∧ t.rank = 1) ∨
    ∃ t, destination w (k,.exit) = .inr (t,.entry) ∧ t.pieceId = k.pieceId ∧
      t.first = k.last+1 ∧ t.rank = 2 := by
  have B := source_bounds hk
  rcases exit_steps hk with nil|⟨s,hs,_,sr⟩
  · left
    have bound := List.getElem?_eq_none_iff.mp nil
    simp only [seqAt,steps,List.length_mapIdx] at bound
    exact ⟨by simp [destination,nil],by omega⟩
  · obtain ⟨u,hu,ur⟩ := (maximal_at hk B.2.1 (le_refl k.last)).members _ B.2.1 (by rfl)
    have H := next_first (p := k.pieceId) hu hs (step_index hs) (by omega)
    rcases sr with sr|sr
    · exact Or.inr (Or.inl ⟨chainFor k.pieceId (seqAt w k) s,by simp [destination,hs,sr],rfl,H,sr⟩)
    · exact Or.inr (Or.inr ⟨chainFor k.pieceId (seqAt w k) s,by simp [destination,hs,sr],rfl,H,sr⟩)

private theorem end_chain {w a} (ha : a ∈ shortEnds w) : a.1 ∈ chains w 3 :=
  (Finset.mem_product.mp (Finset.mem_filter.mp ha).1).1

private theorem from_entry {w k l} (hk : k ∈ chains w 3) (hl : l ∈ chains w 3)
    (p : k.pieceId = l.pieceId) (i : k.first-2 = l.first-2) : k = l := by
  have a := source_bounds hk
  have b := source_bounds hl
  exact same_interval hk hl p (i := k.first) (by rfl) a.2.1 (by omega) (by omega)

private theorem from_exit {w k l} (hk : k ∈ chains w 3) (hl : l ∈ chains w 3)
    (p : k.pieceId = l.pieceId) (i : k.last = l.last) : k = l := by
  have a := source_bounds hk
  have b := source_bounds hl
  exact same_interval hk hl p (i := k.last) a.2.1 (by rfl) (by omega) (by omega)

theorem local_inj {w : List Letter} (_hw : Free 3 w) {a b : EndId}
    (ha : a ∈ shortEnds w) (hb : b ∈ shortEnds w) {r : Resource}
    (ea : destination w a = .inl r) (eb : destination w b = .inl r) : a = b := by
  obtain ⟨k,s⟩ := a
  obtain ⟨l,t⟩ := b
  have hk := end_chain ha
  have hl := end_chain hb
  change k ∈ chains w 3 at hk
  change l ∈ chains w 3 at hl
  have sameRuns (p : k.pieceId = l.pieceId) : L4.runsAt w k = L4.runsAt w l := by simp [L4.runsAt,p]
  cases s <;> cases t
  · rcases entry_destination hk with h|⟨_,h,_⟩ <;> rw [h] at ea <;> cases ea
    rcases entry_destination hl with h|⟨_,h,_⟩ <;> rw [h] at eb <;> simp only [Sum.inl.injEq,Resource.slack.injEq,reduceCtorEq] at eb
    exact congrArg (·,Side.entry) (from_entry hk hl eb.1.symm eb.2.symm)
  · rcases entry_destination hk with h|⟨_,h,_⟩ <;> rw [h] at ea <;> cases ea
    rcases exit_destination hl with ⟨h,_⟩|⟨_,h,_⟩|⟨_,h,_⟩ <;> rw [h] at eb <;> cases eb
  · rcases entry_destination hl with h|⟨_,h,_⟩ <;> rw [h] at eb <;> cases eb
    rcases exit_destination hk with ⟨h,_⟩|⟨_,h,_⟩|⟨_,h,_⟩ <;> rw [h] at ea <;> cases ea
  · rcases exit_destination hk with ⟨h,len⟩|⟨c,h,pc,ic,_⟩|⟨_,h,_⟩ <;> rw [h] at ea <;> cases ea
    · rcases exit_destination hl with ⟨h,len'⟩|⟨_,h,_⟩|⟨_,h,_⟩ <;> rw [h] at eb <;> simp only [Sum.inl.injEq,Resource.terminal.injEq,reduceCtorEq] at eb
      rw [sameRuns eb.symm] at len
      exact congrArg (·,Side.exit) (from_exit hk hl eb.symm (by omega))
    · rcases exit_destination hl with ⟨h,_⟩|⟨d,h,pd,id,_⟩|⟨_,h,_⟩ <;> rw [h] at eb <;> cases eb
      exact congrArg (·,Side.exit) (from_exit hk hl (pc.symm.trans pd) (by omega))

theorem attached_inj {w : List Letter} (_hw : Free 3 w) {a b : EndId}
    (ha : a ∈ shortEnds w) (hb : b ∈ shortEnds w) {t : EndId}
    (ea : destination w a = .inr t) (eb : destination w b = .inr t) : a = b := by
  obtain ⟨k,sa⟩ := a
  obtain ⟨l,sb⟩ := b
  have hk := end_chain ha
  have hl := end_chain hb
  change k ∈ chains w 3 at hk
  change l ∈ chains w 3 at hl
  cases sa <;> cases sb
  · rcases entry_destination hk with h|⟨c,h,pc,ic,_⟩ <;> rw [h] at ea <;> cases ea
    rcases entry_destination hl with h|⟨d,h,pd,id,_⟩ <;> rw [h] at eb <;> cases eb
    exact congrArg (·,Side.entry) (from_entry hk hl (pc.symm.trans pd) (ic.symm.trans id))
  · rcases entry_destination hk with h|⟨_,h,_⟩ <;> rw [h] at ea <;> cases ea
    rcases exit_destination hl with ⟨h,_⟩|⟨_,h,_⟩|⟨_,h,_⟩ <;> rw [h] at eb <;> cases eb
  · rcases entry_destination hl with h|⟨_,h,_⟩ <;> rw [h] at eb <;> cases eb
    rcases exit_destination hk with ⟨h,_⟩|⟨_,h,_⟩|⟨_,h,_⟩ <;> rw [h] at ea <;> cases ea
  · rcases exit_destination hk with ⟨h,_⟩|⟨_,h,_⟩|⟨c,h,pc,ic,_⟩ <;> rw [h] at ea <;> cases ea
    rcases exit_destination hl with ⟨h,_⟩|⟨_,h,_⟩|⟨d,h,pd,id,_⟩ <;> rw [h] at eb <;> cases eb
    exact congrArg (·,Side.exit) (from_exit hk hl (pc.symm.trans pd) (by omega))

end ZiminF34.L5
