import ZiminF34.L5.Injections

set_option maxRecDepth 8192

namespace ZiminF34.L5
open L2 L3

theorem physical_piece {w k r} (hk : k ∈ chains w r) :
    ∃ J, (pieces w)[k.pieceId]? = some J ∧ L4.runsAt w k = pieceRuns w J := by
  obtain ⟨a,ha⟩ := (chain_data hk).2
  obtain ⟨o⟩ := scan_origin (mem_members.mp ha).1
  have e := o.piece_at
  rw [← (chain_fields o).1,(mem_members.mp ha).2] at e
  exact ⟨_,e,by simp [L4.runsAt,e]⟩

theorem target_chain {w k r} {i : Nat} {t : Step} (hk : k ∈ chains w r) (ht : (seqAt w k)[i]? = some t)
    (pos : 0 < t.rank) : chainFor k.pieceId (seqAt w k) t ∈ chains w t.rank := by
  obtain ⟨J,pc,rs⟩ := physical_piece hk
  let ss := steps (pieceRuns w J)
  have ht' : t ∈ ss := by simpa [seqAt,rs,ss] using List.mem_of_getElem? ht
  change chainFor k.pieceId (steps (L4.runsAt w k)) t ∈ _
  rw [rs]
  cases tr : t.transition with
  | first | newLetter => simp [Step.rank,tr] at pos
  | ret old mid =>
    let a : Charge := ⟨k.pieceId,t.runId,old.toSpan.stop-1,t.closing.start,t.before,mid,
      old.letter :: (mid.flatMap Run.word ++ [t.closing.letter]),chainFor k.pieceId ss t⟩
    have mem : a ∈ pieceCharges w k.pieceId J :=
      List.mem_filterMap.mpr ⟨t,ht',by simp [Step.charge,tr,a,ss]⟩
    have real : a ∈ scan w := by
      obtain ⟨bound,e⟩ := List.getElem?_eq_some_iff.mp pc
      apply List.mem_flatten.mpr
      refine ⟨_,?_,mem⟩
      exact List.mem_mapIdx.mpr ⟨k.pieceId,bound,by simp [e]⟩
    exact Finset.mem_image_of_mem Charge.chain (mem_row.mpr ⟨real,by simp [a,Step.rank,tr]⟩)

theorem attached_chain {w k} (hk : k ∈ chains w 3) {side t} (h : destination w (k,side) = .inr t) :
    t.1 ∈ chains w 2 := by
  cases side with
  | entry =>
    obtain ⟨s,u,hs,_,_,_,_⟩ := entry_steps hk
    by_cases r : s.rank = 2
    · simp [destination,hs,r] at h
      rw [← h]
      exact r ▸ target_chain hk hs (by omega)
    · simp [destination,hs,r] at h
  | exit =>
    rcases exit_steps hk with nil|⟨s,hs,_,r⟩
    · simp [destination,nil] at h
    · rcases r with r|r <;> simp [destination,hs,r] at h
      rw [← h]
      exact r ▸ target_chain hk hs (by omega)

theorem chain_triple {w k} (hk : k ∈ chains w 2) :
    k ∈ tripleChains w (chainOrder w k) ∧ chainOrder w k ∈ triples := by
  obtain ⟨a,ha⟩ := (chain_data hk).2
  have ord := chainOrder_eq hk ha
  have legal := used_legal hk (Finset.mem_image_of_mem key ha)
  have rowA := mem_row.mpr ⟨(mem_members.mp ha).1,(member_rank ha).trans (chain_data hk).1⟩
  exact ⟨Finset.mem_image.mpr ⟨a,Finset.mem_filter.mpr ⟨rowA,ord.symm⟩,(mem_members.mp ha).2⟩,
    ord ▸ Finset.mem_image_of_mem Mark.order legal⟩

def twoIndex : EndId → Nat
  | (k,.entry) => k.first-2
  | (k,.exit) => k.last-1
def narrowTwo (w : List Letter) (t : EndId) : Bool :=
  ((L4.runsAt w t.1)[twoIndex t]?.map (fun r : Run => r.size)) == some 1
def twoEnds (w τ : List Letter) := ((tripleChains w τ) ×ˢ sides).filter (narrowTwo w ·)

theorem twoEnds_card (w τ : List Letter) :
    (twoEnds w τ).card = ∑ k ∈ tripleChains w τ, L4.realEnds w k := by
  classical
  have F := Finset.sum_fiberwise_of_maps_to (s := twoEnds w τ) (t := tripleChains w τ)
    (g := Prod.fst) (fun _ ha => (Finset.mem_product.mp (Finset.mem_filter.mp ha).1).1)
    (fun _ => (1:Nat))
  simp at F
  rw [← F]
  apply Finset.sum_congr rfl
  intro k hk
  have eq : ((twoEnds w τ).filter (·.1 = k)) =
      (({(k,Side.entry),(k,Side.exit)} : Finset EndId).filter (narrowTwo w ·)) := by
    ext ⟨l,s⟩
    cases s <;> simp [twoEnds,sides] <;> aesop
  rw [eq]
  simp [Finset.filter_insert, Finset.filter_singleton, L4.realEnds,narrowTwo,twoIndex]
  split_ifs <;> simp_all

theorem attached_run_eq {w a t} (ha : a ∈ shortEnds w) (h : destination w a = .inr t) :
    t.1.pieceId = a.1.pieceId ∧ twoIndex t = markedIndex a := by
  obtain ⟨k,side⟩ := a
  have hk := (Finset.mem_product.mp (Finset.mem_filter.mp ha).1).1
  change k ∈ chains w 3 at hk
  have B := source_bounds hk
  cases side with
  | entry =>
    rcases entry_destination hk with e|⟨l,e,hp,ix,_⟩ <;> rw [e] at h <;> cases h
    exact ⟨hp,by simp [twoIndex,markedIndex,ix] <;> omega⟩
  | exit =>
    rcases exit_destination hk with ⟨e,_⟩|⟨_,e,_⟩|⟨l,e,hp,ix,_⟩ <;> rw [e] at h <;> cases h
    exact ⟨hp,by simp [twoIndex,markedIndex,ix] <;> omega⟩

theorem attached_short {w a t} (ha : a ∈ shortEnds w) (h : destination w a = .inr t) :
    t ∈ twoEnds w (chainOrder w t.1) := by
  obtain ⟨k,side⟩ := a
  have hk := (Finset.mem_product.mp (Finset.mem_filter.mp ha).1).1
  have H := chain_triple (attached_chain hk h)
  obtain ⟨pid,idx⟩ := attached_run_eq ha h
  have width := (Finset.mem_filter.mp ha).2
  obtain ⟨r,rr⟩ := marked_present hk side
  have size : r.size = 1 := by simpa [endWidth,rr] using width
  have sidesMem : t.2 ∈ sides := by cases t.2 <;> simp [sides]
  refine Finset.mem_filter.mpr ⟨Finset.mem_product.mpr ⟨H.1,sidesMem⟩,?_⟩
  have eq : L4.runsAt w t.1 = L4.runsAt w k := by simp [L4.runsAt,pid]
  change (L4.runsAt w k)[markedIndex (k,side)]? = some r at rr
  simp [narrowTwo,eq,idx,rr,size]

theorem receiving_capacity {w τ} (hw : Free 3 w) :
    H w τ ≤ ∑ k ∈ tripleChains w τ, L4.realEnds w k := by
  classical
  rw [← twoEnds_card]
  let S := (shortEnds w).filter fun a => receiver w a = some τ
  have hit {a} (ha : a ∈ S) : ∃ t, destination w a = .inr t ∧ chainOrder w t.1 = τ := by
    have addr := (Finset.mem_filter.mp ha).2
    cases eq : destination w a with
    | inl r => simp [receiver,eq] at addr
    | inr t => exact ⟨t,rfl,by simpa [receiver,eq] using addr⟩
  apply Finset.card_le_card_of_injOn (s := S) (fun a =>
    match destination w a with | .inr t => t | .inl _ => a)
  · intro a ha
    obtain ⟨t,e,addr⟩ := hit ha
    simpa [e,← addr] using attached_short (Finset.mem_filter.mp ha).1 e
  · intro a ha b hb eq
    obtain ⟨t,ea,_⟩ := hit ha
    obtain ⟨u,eb,_⟩ := hit hb
    simp [ea,eb] at eq
    exact attached_inj hw (Finset.mem_filter.mp ha).1 (Finset.mem_filter.mp hb).1 ea (eq ▸ eb)

theorem low_hosts {w τ} (hw : Free 3 w) (ht : τ ∈ triples) :
    H w τ ≤ L4.ends (L4.realFamily w τ) ∧
    (tripleLoss w τ = 0 → H w τ = 0) ∧ (tripleLoss w τ ≤ 1 → H w τ ≤ 2) := by
  have le := receiving_capacity (τ := τ) hw
  have low := L4.physical_low_ends hw ht
  exact ⟨(L4.transfer_family hw ht).2.2.symm ▸ le,fun z => Nat.eq_zero_of_le_zero ((low.1 z) ▸ le),
    fun z => le.trans (low.2 z)⟩

end ZiminF34.L5
