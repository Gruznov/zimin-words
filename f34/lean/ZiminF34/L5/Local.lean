import ZiminF34.L5.LocalCosts

set_option maxRecDepth 8192

namespace ZiminF34.L5
open L2 L3

abbrev Credit := Resource × Int

def pieceCredits (w : List Letter) (pid : Nat) (J : Span) : List Credit :=
  (.terminal pid, finalPhi w J) ::
    (steps (pieceRuns w J)).map (fun t => (.slack pid t.runId,slack t))

noncomputable def credits (w : List Letter) : List Credit :=
  ((pieces w).mapIdx (pieceCredits w)).flatten ++
  (chains w 1).toList.map (fun k => (.one k,deltaOne w k))

def paid (xs : List Credit) : Finset Resource :=
  ((xs.filter (fun v => decide (1 ≤ v.2))).map Prod.fst).toFinset

theorem credit_value {w a r} (hw : Free 3 w) (ha : a ∈ shortEnds w)
    (dest : destination w a = .inl r) : r ∈ paid (credits w) := by
  obtain ⟨k,side⟩ := a
  have hk := (Finset.mem_product.mp (Finset.mem_filter.mp ha).1).1
  change k ∈ chains w 3 at hk
  obtain ⟨J,pc,rs⟩ := physical_piece hk
  have jd := List.getElem?_eq_some_iff.mp pc
  have piece (v : Credit) (hv : v ∈ pieceCredits w k.pieceId J) : v ∈ credits w := by
    apply List.mem_append_left
    apply List.mem_flatten.mpr
    exact ⟨_,List.mem_mapIdx.mpr ⟨_,jd.1,by rw [jd.2]⟩,hv⟩
  have use {z : Int} (hz : 1 ≤ z) (m : (r,z) ∈ credits w) : r ∈ paid (credits w) := by
    apply List.mem_toFinset.mpr
    exact List.mem_map.mpr ⟨(r,z),List.mem_filter.mpr ⟨m,by simpa using hz⟩,rfl⟩
  cases side with
  | entry =>
    rcases entry_destination hk with d|⟨_,d,_⟩ <;> rw [d] at dest <;> cases dest
    obtain ⟨t,ht,_,_,value⟩ := entry_slack hk d
    have one := (Finset.mem_filter.mp ha).2
    rw [one] at value
    apply use (z := slack t) (by omega)
    apply piece
    apply List.mem_cons_of_mem
    exact List.mem_map.mpr ⟨t,by simpa [seqAt,rs] using List.mem_of_getElem? ht,
      by rw [step_index ht]⟩
  | exit =>
    rcases exit_destination hk with ⟨d,len⟩|⟨l,d,pid,ix,rank⟩|⟨_,d,_⟩ <;> rw [d] at dest <;> cases dest
    · exact use (terminal_cost hk ha len pc) (piece _ List.mem_cons_self)
    · have act : l ∈ chains w 1 := by
        rcases exit_steps hk with nil|⟨s,hs,_,sr⟩
        · simp [destination,nil] at d
        · rcases sr with sr|sr <;> simp [destination,hs,sr] at d
          rw [← d]; exact sr ▸ target_chain hk hs (by omega)
      have narrow := short_read ha
      have B := source_bounds hk
      have L : L4.runsAt w l = L4.runsAt w k := by simp [L4.runsAt,pid]
      have h := one_short_old hw act (by simpa [L,ix,show k.last+1-2=k.last-1 by omega,
        markedRun,markedIndex] using narrow)
      exact use h (List.mem_append_right _ (List.mem_map.mpr ⟨l,Finset.mem_toList.mpr act,rfl⟩))

private theorem paid_le (xs : List Credit) (nonneg : ∀ v ∈ xs, 0 ≤ v.2) :
    ((paid xs).card : Int) ≤ (xs.map Prod.snd).sum := by
  induction xs with
  | nil => simp [paid]
  | cons a xs ih =>
    have h := ih (fun v hv => nonneg v (by simp [hv]))
    have n := nonneg a (by simp)
    by_cases yes : 1 ≤ a.2
    · have eq : paid (a::xs) = insert a.1 (paid xs) := by simp [paid,yes]
      have le := Finset.card_insert_le a.1 (paid xs)
      rw [eq]; simp only [List.map_cons,List.sum_cons]; omega
    · simp [paid,yes] at h ⊢
      omega

private theorem pieces_cost (w : List Letter) (js : List Span) (start : Nat) :
    (((js.mapIdx (fun i => pieceCredits w (start+i))).flatten).map Prod.snd).sum =
      (js.map (finalPhi w)).sum + (js.map (pieceSlack w)).sum := by
  induction js generalizing start with
  | nil => simp
  | cons J js ih =>
    simp only [List.mapIdx_cons,List.flatten_cons,List.map_append,List.sum_append,
      List.map_cons,List.sum_cons,Nat.add_zero]
    have eq : (fun i => pieceCredits w (start+(i+1))) = (fun i => pieceCredits w ((start+1)+i)) := by
      funext i; rw [show start+(i+1)=(start+1)+i by omega]
    rw [eq,ih (start+1)]
    simp only [pieceCredits,List.map_cons,List.sum_cons,List.map_map,Function.comp_def]
    change finalPhi w J + pieceSlack w J + (_ + _) = (_ + _) + (_ + _)
    omega

theorem local_bound (w : List Letter) (hw : Free 3 w) : (E w : Int) ≤ lossA w := by
  classical
  let S := (shortEnds w).filter fun a => receiver w a = none
  let f (a : EndId) : Resource := match destination w a with | .inl r => r | .inr _ => .terminal 0
  have dest {a} (ha : a ∈ S) : destination w a = .inl (f a) := by
    have d := (Finset.mem_filter.mp ha).2
    cases e : destination w a with
    | inl r => simp [f,e]
    | inr t => simp [receiver,e] at d
  have inject := Finset.card_le_card_of_injOn (s := S) (t := paid (credits w)) f
    (fun _ ha => credit_value hw (Finset.mem_filter.mp ha).1 (dest ha)) (by
      intro a ha b hb eq
      exact local_inj hw (Finset.mem_filter.mp ha).1 (Finset.mem_filter.mp hb).1 (dest ha) (eq ▸ dest hb))
  have p := paid_le (credits w) (by
    intro v hv
    rcases List.mem_append.mp hv with fromPiece|fromOne
    · obtain ⟨xs,hs,h⟩ := List.mem_flatten.mp fromPiece
      obtain ⟨i,hi,eq⟩ := List.mem_mapIdx.mp hs
      rw [← eq] at h
      have J := List.getElem_mem (l := pieces w) hi
      rcases List.mem_cons.mp h with rfl|h
      · exact final_phi_nonneg J
      · obtain ⟨t,ht,rfl⟩ := List.mem_map.mp h
        exact nonreturn_slack J ht
    · obtain ⟨k,hk,rfl⟩ := List.mem_map.mp fromOne
      exact chain_one hw (Finset.mem_toList.mp hk))
  have pc := pieces_cost w (pieces w) 0
  simp only [Nat.zero_add] at pc
  have mass : ((credits w).map Prod.snd).sum = ((pieces w).map (finalPhi w)).sum +
      ((pieces w).map (pieceSlack w)).sum + ∑ k ∈ chains w 1, deltaOne w k := by
    simp only [credits,List.map_append,List.sum_append,List.map_map,Function.comp_def,pc,Finset.sum_map_toList]
  rw [mass] at p
  have z := zero_terms_nonneg hw
  have d := one_decomposition w hw
  have miss : 0 ≤ missingOne w := Finset.sum_nonneg fun _ _ => add_nonneg (by decide) (Int.natCast_nonneg _)
  change E w ≤ _ at inject
  unfold lossA lossZero
  omega

end ZiminF34.L5
