import ZiminF34.L5.Parity
import ZiminF34.L5.Singleton

set_option maxRecDepth 8192

namespace ZiminF34.L5
open L2 L3

theorem end_letters {w k} (hk : k ∈ chains w 3) :
    endLetter w (k,.entry) = letter w k 1 ∧ endLetter w (k,.exit) = letter w k (L4.nReturns k+2) := by
  have B := source_bounds hk
  have i : k.first-4+1=k.first-3 := by omega
  have j : k.first-4+(L4.nReturns k+2)=k.last-1 := by unfold L4.nReturns; omega
  simp [endLetter,markedRun,markedIndex,letter,runAt,i,j]

private theorem separated : ∀ a b c d : Letter, [a,b,c,d].Nodup →
    pairOf (cycle [a,b,c,d]) b ≠ pairOf (cycle [a,b,c,d]) c := by decide +kernel

theorem marked_pair_ne {w k} (hk : k ∈ chains w 3) :
    pairOf (chainOrder w k) (letter w k 1) ≠ pairOf (chainOrder w k) (letter w k 2) := by
  have B := source_bounds hk
  have h := read_order_three hk (j := k.first) (by rfl) B.2.1
  have i : k.first-4+1=k.first-3 := by omega
  have j : k.first-4+2=k.first-2 := by omega
  rw [h.2.2]
  simpa [letter,runAt,atLetter,i,j] using separated _ _ _ _ h.1

theorem block_support {w σ f k b} (hw : Free 3 w) (hd : orderLoss w σ = 0)
    (hk : k ∈ orderChains w σ) (hb : b < L4.nReturns k/8) (eq : blockFun w k b = f) :
    let a := (k,Side.entry)
    let z := (k,Side.exit)
    pairOf σ (endLetter w a) ≠ pairOf σ (endLetter w z) ∧
    widthOf (f (endLetter w a)) = endWidth w a ∧ widthOf (f (endLetter w z)) = endWidth w z := by
  have kr := (Finset.mem_filter.mp hk).1
  have O := (Finset.mem_filter.mp hk).2
  have doubled := zero_chain_doubled hw hd hk
  obtain ⟨B,hB⟩ := eight_dvd hw kr doubled
  have E := end_letters kr
  have last : letter w k (L4.nReturns k+2) = letter w k 2 := by
    rw [letter_residue kr (L4.nReturns k+2) (by omega),show (L4.nReturns k+2)%4=2 by omega]
  have W := doubled_ends hw kr doubled
  dsimp only
  rw [E.1,E.2,last,W.1,W.2,← eq]
  exact ⟨O ▸ marked_pair_ne kr, doubled_block_ends hw kr doubled hb 1 (.inl rfl),
    doubled_block_ends hw kr doubled hb 2 (.inr rfl)⟩

private theorem covers_pair {i j : Fin 2} (ne : i ≠ j) (p : Fin 2) : i = p ∨ j = p := by omega

theorem zero_pair {w σ} (hw : Free 3 w) (ho : σ ∈ orders) (hd : orderLoss w σ = 0)
    (p : Fin 2) : 2 ≤ s w σ p := by
  obtain ⟨v,all⟩ := parity_class hw ho hd
  obtain ⟨f,g,pf,pg,short,diff⟩ := pair_witnesses σ ho p v
  obtain ⟨k,hk,b,hb,eq⟩ := (all f).mpr pf
  obtain ⟨l,hl,d,hD,eq'⟩ := (all g).mpr pg
  have A := block_support hw hd hk hb eq
  have B := block_support hw hd hl hD eq'
  have ne : k ≠ l := by
    rintro rfl
    have common (t : Side) : f (endLetter w (k,t)) = g (endLetter w (k,t)) := by
      have inj : Function.Injective widthOf := by intro x y he; cases x <;> cases y <;> simp_all [widthOf]
      cases t with
      | entry => exact inj (A.2.1.trans B.2.1.symm)
      | exit => exact inj (A.2.2.trans B.2.2.symm)
    by_cases h : pairOf σ (endLetter w (k,.entry)) = p
    · exact diff _ (fun he => A.1 (h.trans he.symm)) (common .exit)
    · exact diff _ h (common .entry)
  have pick {K : ChainId} (hc : K ∈ orderChains w σ) (u : WidthFn)
      (n : pairOf σ (endLetter w (K,.entry)) ≠ pairOf σ (endLetter w (K,.exit)))
      (z : ∀ c, pairOf σ c = p → u c = false)
      (a : widthOf (u (endLetter w (K,.entry))) = endWidth w (K,.entry))
      (b : widthOf (u (endLetter w (K,.exit))) = endWidth w (K,.exit)) :
      ∃ t : Side, (K,t) ∈ pairEnds w σ p := by
    have hs := Finset.mem_filter.mp hc
    rcases covers_pair n p with h|h
    · refine ⟨.entry,Finset.mem_filter.mpr ⟨Finset.mem_filter.mpr
        ⟨Finset.mem_product.mpr ⟨hs.1,by simp [sides]⟩,?_⟩,hs.2,h⟩⟩
      rw [← a,z _ h]; rfl
    · refine ⟨.exit,Finset.mem_filter.mpr ⟨Finset.mem_filter.mpr
        ⟨Finset.mem_product.mpr ⟨hs.1,by simp [sides]⟩,?_⟩,hs.2,h⟩⟩
      rw [← b,z _ h]; rfl
  obtain ⟨t,kt⟩ := pick hk f A.1 (fun c h => (short c h).1) A.2.1 A.2.2
  obtain ⟨u,lu⟩ := pick hl g B.1 (fun c h => (short c h).2) B.2.1 B.2.2
  exact Finset.one_lt_card.mpr ⟨_,kt,_,lu,fun e => ne (congrArg Prod.fst e)⟩

theorem zero_deficit {w σ} (hw : Free 3 w) (ho : σ ∈ orders) (hd : orderLoss w σ = 0) :
    deficit w σ = 0 := by
  simp [deficit,Fin.sum_univ_two,min_eq_left (zero_pair hw ho hd 0),min_eq_left (zero_pair hw ho hd 1)]

theorem one_short_pair {w σ} (hw : Free 3 w) (ho : σ ∈ orders) (hd : orderLoss w σ = 1) :
    ∃ k ∈ orderChains w σ, ∃ p, endLetter w (k,.entry) = endLetter w (k,.exit) ∧
      (k,Side.entry) ∈ pairEnds w σ p ∧ (k,Side.exit) ∈ pairEnds w σ p := by
  obtain ⟨m,hs,mw⟩ := loss_one_singleton hw hd
  obtain ⟨a,ha⟩ := Finset.card_pos.mp (show 0 < (fiber (actual w) m).card by change 0 < count w m; rw [hs.2.1]; decide)
  obtain ⟨ar,am⟩ := Finset.mem_filter.mp ha
  have scanA := mem_actual.mp ar
  have rank : a.internal.length = 3 := by
    have legal : key a ∈ classMarks 3 σ := am ▸ hs.1
    simpa [key] using (mem_marks.mp (Finset.mem_filter.mp legal).1).1
  let k := a.chain
  have kr : k ∈ chains w 3 := Finset.mem_image_of_mem _ (mem_row.mpr ⟨scanA,rank⟩)
  have mem : a ∈ members w k := mem_members.mpr ⟨scanA,rfl⟩
  have ord : chainOrder w k = σ :=
    (chainOrder_eq kr mem).trans ((congrArg Mark.order am).trans (Finset.mem_filter.mp hs.1).2)
  have geo := singleton_geometry hw ho hs (Finset.mem_filter.mpr ⟨kr,ord⟩) mem am
  have ends := end_letters kr
  have same := letter_residue kr (L4.nReturns k+2) (by omega)
  rw [show (L4.nReturns k+2)%4=1 by omega] at same
  let p := pairOf σ (letter w k 1)
  have get (t : Side) : (k,t) ∈ pairEnds w σ p := by
    refine Finset.mem_filter.mpr ⟨Finset.mem_filter.mpr ⟨Finset.mem_product.mpr ⟨kr,?_⟩,?_⟩,ord,?_⟩
    · cases t <;> simp [sides]
    · cases t <;> omega
    · cases t <;> simp [p,ends.1,ends.2,same]
  exact ⟨k,Finset.mem_filter.mpr ⟨kr,ord⟩,p,ends.1.trans (ends.2.trans same).symm,get .entry,get .exit⟩

theorem one_deficit {w σ} (hw : Free 3 w) (ho : σ ∈ orders) (hd : orderLoss w σ = 1) :
    deficit w σ ≤ 2 := by
  obtain ⟨k,_,p,_,a,b⟩ := one_short_pair hw ho hd
  have n : 2 ≤ s w σ p := Finset.one_lt_card.mpr ⟨_,a,_,b,by simp⟩
  simp only [deficit,Fin.sum_univ_two]
  rcases (show p=0 ∨ p=1 by omega) with h|h <;> rw [h] at n <;> omega

theorem order_deficit {w σ} (hw : Free 3 w) (ho : σ ∈ orders) :
    deficit w σ ≤ 2 * orderLoss w σ := by
  have sign := order_loss_nonneg hw σ
  rcases (show orderLoss w σ = 0 ∨ orderLoss w σ = 1 ∨ 2 ≤ orderLoss w σ by omega) with h|h|h
  · rw [zero_deficit hw ho h,h]; decide
  · have := one_deficit hw ho h; omega
  · exact high_loss h

end ZiminF34.L5
