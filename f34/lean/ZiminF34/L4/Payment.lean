import ZiminF34.L4.Trace

namespace ZiminF34.L4
open L2 L3

theorem selected_image {w τ k} (hk : k ∈ tripleChains w τ) :
    Finset.univ.image (selected hk) = members w k := by
  ext a
  constructor
  · intro hm
    obtain ⟨i,_,rfl⟩ := Finset.mem_image.mp hm
    exact (selected_spec hk i).1
  · intro ha
    have H := member_interval ha
    let i : Fin (nReturns k) := ⟨a.runId-k.first,by unfold nReturns; omega⟩
    obtain ⟨hb,ib⟩ := selected_spec hk i
    have ix : a.runId = k.first+i := by dsimp [i]; omega
    exact Finset.mem_image.mpr ⟨i,Finset.mem_univ _,eq_at_index (mem_members.mp hb).1
      (mem_members.mp ha).1 ((mem_members.mp hb).2.trans (mem_members.mp ha).2.symm) (ib.trans ix.symm)⟩

theorem selected_injective {w τ k} (hk : k ∈ tripleChains w τ) : Function.Injective (selected hk) := by
  intro i j e
  have E := congrArg Charge.runId e
  rw [(selected_spec hk i).2,(selected_spec hk j).2] at E
  exact Fin.ext (by omega)

theorem entrance {w τ k a} (hk : k ∈ tripleChains w τ) (ha : a ∈ members w k)
    (ix : a.runId = k.first) :
    ((realChain w τ k).four = true ↔ a.before.length = 4) ∧
    (a.before.length = 3 ∨ a.before.length = 4) := by
  have e := hit_eq (i := 0) ha (by simpa using ix)
  have H := price_two (mem_members.mp ha).1 ((member_rank ha).trans (chain_data (triple_chain_data hk).1).1)
  exact ⟨by simp [realChain,e],H.2.2.1⟩

def entrancePay (C : Chain) : Int := if C.four then (wid C.first : Int) else 0

theorem indexed_price {w τ k} (ht : τ ∈ triples) (hk : k ∈ tripleChains w τ)
    (i : Fin (nReturns k)) :
    L3.pay (selected hk i) = (if i.val = 0 then entrancePay (realChain w τ k) else 0) +
      (wid (tokenAt w τ k i).2.2 : Int) := by
  let a := selected hk i
  obtain ⟨ha,ix⟩ := selected_spec hk i
  change a.runId = k.first+i.val at ix
  change a ∈ members w k at ha
  have h := price_two (mem_members.mp ha).1 ((member_rank ha).trans (chain_data (triple_chain_data hk).1).1)
  have e := h.2.2.2.1
  rw [← token_decoded ht hk ha ix] at e
  change L3.pay a = (if a.before.length = 4 then (wid (tokenAt w τ k i).2.1 : Int) else 0) + (wid (tokenAt w τ k i).2.2 : Int) at e
  by_cases z : i.val = 0
  · have j : a.runId = k.first := by rw [ix,z]; simp
    have first := (entrance hk ha j).1
    rw [if_pos z,e]
    change _ = (if (realChain w τ k).four then (wid (tokenAt w τ k 0).2.1 : Int) else 0) + _
    by_cases four : a.before.length = 4
    · simp [first.mpr four,four,z]
    · simp [show (realChain w τ k).four ≠ true from fun q => four (first.mp q),four,z]
  · have j : a.runId ≠ a.chain.first := by
      change a.runId ≠ a.chain.first
      rw [(mem_members.mp ha).2,ix]; omega
    rw [if_neg z,e,h.2.2.2.2 j]
    simp

theorem real_payment {w τ k} (ht : τ ∈ triples) (hk : k ∈ tripleChains w τ) :
    L4.pay (realChain w τ k) = chainPay w k := by
  unfold chainPay
  rw [← selected_image hk,Finset.sum_image (fun _ _ _ _ eq => selected_injective hk eq)]
  simp_rw [indexed_price ht hk]
  rw [Finset.sum_add_distrib]
  let first : Fin (nReturns k) := ⟨0,returns_pos hk⟩
  have atZero (i : Fin (nReturns k)) : (i.val = 0) = (i = first) := propext ⟨fun h => Fin.ext h,fun h => h ▸ rfl⟩
  simp_rw [atZero]
  rw [Finset.sum_ite_eq',if_pos (Finset.mem_univ _)]
  unfold L4.pay
  congr 1
  simp [realChain,List.map_ofFn,List.sum_ofFn,Function.comp_def]

theorem real_last {w τ k} (hk : k ∈ tripleChains w τ) :
    (realChain w τ k).tail.getLastD (realChain w τ k).first = (tokenAt w τ k (nReturns k-1)).2.2 := by
  have pos := returns_pos hk
  let ts := (realChain w τ k).tail
  have len : ts.length = nReturns k := by simp [ts,realChain]
  have lt : nReturns k - 1 < ts.length := by omega
  change ts.getLastD _ = _
  rw [List.getLastD_eq_getLast?,List.getLast?_eq_getElem?,len,List.getElem?_eq_getElem lt]
  simp [ts,realChain,List.getElem_ofFn]

theorem endpoint_counts {w τ k} (ht : τ ∈ triples) (hk : k ∈ tripleChains w τ) :
    endCount (realChain w τ k) = realEnds w k := by
  have pos := returns_pos hk
  obtain ⟨a,ha,ix⟩ := indexed_member hk ⟨0,pos⟩
  obtain ⟨b,hb,jx⟩ := indexed_member hk ⟨nReturns k-1,by omega⟩
  obtain ⟨x⟩ := source_row ht hk ha ix
  obtain ⟨y⟩ := source_row ht hk hb jx
  have hlast : k.first+(nReturns k-1) = k.last := by unfold nReturns at *; omega
  have L : (runsAt w k)[k.first-2]? = some x.left := x.left_at
  have R : (runsAt w k)[k.last-1]? = some y.right :=
    (congrArg (fun j : Nat => (runsAt w k)[j-1]?) hlast.symm).trans y.right_at
  have left : ((runsAt w k)[k.first-2]?.map (fun r => r.size)) = some (wid (tokenAt w τ k 0).2.1) :=
    (congrArg (Option.map (fun r : Run => r.size)) L).trans (congrArg some x.left_size)
  have right : ((runsAt w k)[k.last-1]?.map (fun r => r.size)) = some (wid (tokenAt w τ k (nReturns k-1)).2.2) :=
    (congrArg (Option.map (fun r : Run => r.size)) R).trans (congrArg some y.right_size)
  rw [endCount,real_last hk]
  simp only [realEnds,left,right,Option.some.injEq]
  change tip (tokenAt w τ k 0).2.1 + tip (tokenAt w τ k (nReturns k-1)).2.2 = _
  cases (tokenAt w τ k 0).2.1 <;> cases (tokenAt w τ k (nReturns k-1)).2.2 <;> rfl

end ZiminF34.L4
