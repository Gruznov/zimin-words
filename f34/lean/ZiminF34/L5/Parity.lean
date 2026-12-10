import ZiminF34.L5.Blocks

set_option maxRecDepth 8192

namespace ZiminF34.L5
open L2 L3

def Chosen (w σ : List Letter) (f : WidthFn) : Prop :=
  ∃ k ∈ orderChains w σ, ∃ b < L4.nReturns k / 8, blockFun w k b = f

private theorem mark_legal : ∀ σ ∈ orders, ∀ (c : Letter) (f : WidthFn),
    orderMark σ c f ∈ classMarks 3 σ := by decide +kernel
private theorem mark_fiber : ∀ σ ∈ orders, ∀ (c : Letter) (f g : WidthFn),
    orderMark σ c f = orderMark σ c g ↔ f = g ∨ f = flip g c := by decide +kernel
private theorem flips : ∀ (f : WidthFn) (c : Letter), flip (flip f c) c = f ∧ flip f c ≠ f := by
  decide +kernel

/-- Two physical blocks charging the same mark coincide, including their piece,
chain bounds and block number. Both charges named here are in the first half. -/
theorem blocks_unique {w k l b d r u} (hw : Free 3 w) (hk : k ∈ chains w 3)
    (hl : l ∈ chains w 3) (hb : b < L4.nReturns k / 8) (hd : d < L4.nReturns l / 8)
    (hr : r < 4) (hu : u < 4) (eq : markAt w k (8*b+r) = markAt w l (8*d+u)) :
    k = l ∧ b = d := by
  have bi : 8*b+r < L4.nReturns k := by omega
  have di : 8*d+u < L4.nReturns l := by omega
  obtain ⟨a,ha,ia⟩ := member_offset hk bi
  obtain ⟨q,hq,iq⟩ := member_offset hl di
  have marksEq := eq
  rw [markAt_eq ha ia,markAt_eq hq iq] at marksEq
  have same := used_unique hw (Finset.mem_image_of_mem key ha)
    (Option.some.inj marksEq ▸ Finset.mem_image_of_mem key hq)
  subst l
  refine ⟨rfl,?_⟩
  rcases lt_trichotomy b d with h|h|h
  · have := mark_spacing hw hk bi di (by omega) eq; omega
  · exact h
  · have := mark_spacing hw hk di bi (by omega) eq.symm; omega

theorem cube_edge {w σ} (hw : Free 3 w) (ho : σ ∈ orders) (loss : orderLoss w σ = 0)
    (f : WidthFn) (c : Letter) : Chosen w σ (flip f c) ↔ ¬ Chosen w σ f := by
  let m := orderMark σ c f
  have hm := mark_legal σ ho c f
  have mf : orderMark σ c (flip f c) = m := (mark_fiber σ ho c _ _).mpr (.inr rfl)
  constructor
  · rintro ⟨k,hk,b,hb,be⟩ ⟨l,hl,d,hd,de⟩
    have dk := zero_chain_doubled hw loss hk
    have dl := zero_chain_doubled hw loss hl
    obtain ⟨r,hr,rc⟩ := phase_exists (Finset.mem_filter.mp hk).1 c
    obtain ⟨u,hu,uc⟩ := phase_exists (Finset.mem_filter.mp hl).1 c
    have first := block_mark hw (Finset.mem_filter.mp hk).1 dk hb hr
    have second := block_mark hw (Finset.mem_filter.mp hl).1 dl hd hu
    rw [(Finset.mem_filter.mp hk).2,be,rc,mf] at first
    rw [(Finset.mem_filter.mp hl).2,de,uc] at second
    obtain ⟨rfl,rfl⟩ := blocks_unique hw (Finset.mem_filter.mp hk).1 (Finset.mem_filter.mp hl).1 hb hd hr hu
      (first.trans second.symm)
    exact (flips f c).2 (be.symm.trans de)
  · intro no
    have two := zero_all_doubled hw loss m hm
    have nonempty : (fiber (actual w) m).Nonempty := Finset.card_pos.mp (by change 0 < count w m; omega)
    obtain ⟨a,ha⟩ := nonempty
    obtain ⟨ar,am⟩ := Finset.mem_filter.mp ha
    have scanA := mem_actual.mp ar
    have rank : a.internal.length = 3 := by
      have legal : key a ∈ classMarks 3 σ := am ▸ hm
      simpa [key] using (mem_marks.mp (Finset.mem_filter.mp legal).1).1
    let k := a.chain
    have hk : k ∈ chains w 3 := Finset.mem_image_of_mem _ (mem_row.mpr ⟨scanA,rank⟩)
    have mem : a ∈ members w k := mem_members.mpr ⟨scanA,rfl⟩
    have ord : chainOrder w k = σ :=
      (chainOrder_eq hk mem).trans ((congrArg Mark.order am).trans (Finset.mem_filter.mp hm).2)
    have cls : k ∈ orderChains w σ := Finset.mem_filter.mpr ⟨hk,ord⟩
    have doubled := zero_chain_doubled hw loss cls
    obtain ⟨B,hB⟩ := eight_dvd hw hk doubled
    let i := a.runId-k.first
    let b := i/8
    let r := i%4
    have intv := L4.member_interval mem
    have ix : a.runId = k.first+i := by dsimp [i]; omega
    have inside : i < L4.nReturns k := by unfold L4.nReturns; omega
    have inB : b < L4.nReturns k / 8 := by dsimp [b]; omega
    have hr : r < 4 := Nat.mod_lt _ (by decide)
    have pm := physical_pairs hw hk doubled hr b (by omega)
    have same : markAt w k (8*b+r) = some m := by
      have actualM := (markAt_eq mem ix).trans (congrArg some am)
      rcases (show i=8*b+r ∨ i=8*b+r+4 by dsimp [b,r]; omega) with e|e
      · rwa [e] at actualM
      · rw [pm.2,← e]; exact actualM
    rw [block_mark hw hk doubled inB hr,ord] at same
    have eq := Option.some.inj same
    have outer := congrArg Mark.outer eq
    change letter w k r = c at outer
    rw [outer] at eq
    rcases (mark_fiber σ ho c _ _).mp eq with e|e
    · exact (no ⟨_,cls,b,inB,e⟩).elim
    · exact ⟨_,cls,b,inB,e⟩

theorem parity_class {w σ} (hw : Free 3 w) (hs : σ ∈ orders) (hd : orderLoss w σ = 0) :
    ∃ p : Bool, ∀ f : WidthFn, Chosen w σ f ↔ parity f = p :=
  cube_parity _ (cube_edge hw hs hd)

end ZiminF34.L5
