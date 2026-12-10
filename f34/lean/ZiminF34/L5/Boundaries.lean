import ZiminF34.L5.Ends

set_option maxRecDepth 8192

namespace ZiminF34.L5
open L2 L3

abbrev seqAt (w : List Letter) (k : ChainId) := steps (L4.runsAt w k)

theorem maximal_at {w k r i} (hk : k ∈ chains w r) (lo : k.first ≤ i) (hi : i ≤ k.last) :
    MaximalRankAt (seqAt w k) r i k.first k.last := by
  obtain ⟨a,ha,ix⟩ := member_at hk lo hi
  obtain ⟨o⟩ := scan_origin (mem_members.mp ha).1
  have pc := o.piece_at
  have ec := (mem_members.mp ha).2
  rw [← (chain_fields o).1,ec] at pc
  have m := o.maximal_chain
  rw [ec,ix,(member_rank ha).trans (chain_data hk).1] at m
  simpa [seqAt,L4.runsAt,pc] using m

theorem same_interval {w k l r i} (hk : k ∈ chains w r) (hl : l ∈ chains w r)
    (hp : k.pieceId = l.pieceId) (kl : k.first ≤ i) (ku : i ≤ k.last)
    (ll : l.first ≤ i) (lu : i ≤ l.last) : k = l := by
  have a := maximal_at hk kl ku
  have b := maximal_at hl ll lu
  have eq : seqAt w k = seqAt w l := by simp [seqAt,L4.runsAt,hp]
  rw [eq] at a
  obtain ⟨f,g⟩ := a.unique b
  have rank := (chain_data hk).1.trans (chain_data hl).1.symm
  cases k; cases l; simp_all

theorem step_index {rs : List Run} {i : Nat} {s : Step} (h : (steps rs)[i]? = some s) :
    s.runId = i := by
  obtain ⟨hi,v⟩ := List.getElem?_eq_some_iff.mp h
  simp [← v,steps]

theorem step_link {rs : List Run} {i : Nat} {u v : Step}
    (hu : (steps rs)[i]? = some u) (hv : (steps rs)[i+1]? = some v) :
    afterState u = v.before := by
  have a := state_after rs u (List.mem_of_getElem? hu)
  have b := (step_state (List.mem_of_getElem? hv)).2.1
  rw [step_index hu] at a
  rw [step_index hv] at b
  exact a.trans b.symm

private theorem before_cases {rs : List Run} {s : Step} (hs : s ∈ steps rs) {n : Nat}
    (hn : 1 < n) (eq : (afterState s).length = n) :
    (s.transition = .newLetter ∧ s.before.length+1 = n) ∨ s.rank+1 = n := by
  cases ht : s.transition with
  | first =>
    have H := (step_state hs).2.2.2
    rw [ht] at H
    simp [afterState,ht,H.2.1] at eq
    omega
  | newLetter => exact Or.inl ⟨rfl,by simpa [afterState,ht] using eq⟩
  | ret old mid => exact Or.inr (by simpa [Step.rank,ht,afterState] using eq)

theorem entry_steps {w k} (hk : k ∈ chains w 3) :
    ∃ t u, (seqAt w k)[k.first-2]? = some t ∧ (seqAt w k)[k.first-1]? = some u ∧
      u.transition = .newLetter ∧ u.before.length = 3 ∧
      ((t.transition = .newLetter ∧ t.before.length = 2) ∨ t.rank = 2) := by
  have B := source_bounds hk
  let seq := seqAt w k
  have M := maximal_at hk (i := k.first) (by rfl) B.2.1
  obtain ⟨v,hv,rv⟩ := M.members _ (by rfl) B.2.1
  have bound : k.first < seq.length := (List.getElem?_eq_some_iff.mp hv).1
  obtain ⟨u,hu⟩ : ∃ u, seq[k.first-1]? = some u := ⟨_,List.getElem?_eq_getElem (by omega)⟩
  obtain ⟨t,ht⟩ : ∃ t, seq[k.first-2]? = some t := ⟨_,List.getElem?_eq_getElem (by omega)⟩
  have l := step_state_lengths hv (by omega)
  have lv : v.before.length = 4 := by omega
  have link := step_link hu (v := v) (by simpa [show k.first-1+1=k.first by omega] using hv)
  have bad := M.before _ (show k.first-1+1=k.first by omega) u hu
  have U := before_cases (List.mem_of_getElem? hu) (by decide : 1 < 4) (by rwa [link])
  obtain ⟨ue,ul⟩ := U.resolve_right (by omega)
  have ul' : u.before.length = 3 := by omega
  have link' := step_link ht (v := u) (by simpa [show k.first-2+1=k.first-1 by omega] using hu)
  have T := before_cases (List.mem_of_getElem? ht) (by decide : 1 < 3) (by rwa [link'])
  refine ⟨t,u,ht,hu,ue,ul',?_⟩
  rcases T with ⟨te,tl⟩| tr
  · exact Or.inl ⟨te,by omega⟩
  · exact Or.inr (by omega)

theorem exit_steps {w k} (hk : k ∈ chains w 3) :
    (seqAt w k)[k.last+1]? = none ∨ ∃ t, (seqAt w k)[k.last+1]? = some t ∧
      t.before.length = 4 ∧ (t.rank = 1 ∨ t.rank = 2) := by
  have B := source_bounds hk
  have M := maximal_at hk B.2.1 (i := k.last) (by rfl)
  obtain ⟨v,hv,rv⟩ := M.members _ B.2.1 (by rfl)
  cases eq : (seqAt w k)[k.last+1]? with
  | none => exact Or.inl rfl
  | some t =>
    have ht := List.mem_of_getElem? eq
    have link := step_link hv eq
    have H := (step_state_lengths hv (by omega)).2.2
    have before := (step_state ht).2.1
    rw [step_index eq] at before
    have four : t.before.length = 4 := by rw [before,H,rv]
    have stop := M.after t eq
    refine Or.inr ⟨t,rfl,four,?_⟩
    have after := state_after _ t ht
    have small : (afterState t).length ≤ 4 := after ▸ longest_length_le_four _
    cases he : t.transition with
    | first | newLetter => simp [afterState,he,four] at small
    | ret old mid =>
      have pc : ∃ J, (pieces w)[k.pieceId]? = some J ∧ L4.runsAt w k = pieceRuns w J := by
        obtain ⟨a,ha⟩ := (chain_data hk).2
        obtain ⟨o⟩ := scan_origin (mem_members.mp ha).1
        have e := o.piece_at
        rw [← (chain_fields o).1,(mem_members.mp ha).2] at e
        exact ⟨_,e,by simp [L4.runsAt,e]⟩
      obtain ⟨J,pj,run⟩ := pc
      have ht' : t ∈ steps (pieceRuns w J) := by simpa [seqAt,run] using ht
      obtain ⟨a,ha,_,_,_,midEq,_⟩ := every_return_charged pj ht' he
      obtain ⟨o⟩ := scan_origin ha
      have r := o.rank_bounds
      rw [midEq] at r
      simp only [Step.rank,he] at stop ⊢
      omega

end ZiminF34.L5
