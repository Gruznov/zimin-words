import ZiminF34.L4.Payment
import ZiminF34.L4.Families

namespace ZiminF34.L4
open L2 L3

structure Represents (w τ : List Letter) (k : ChainId) (C : Chain) : Prop where
  valid : Valid C
  length_eq : C.tail.length = nReturns k
  charges : ∀ i : Fin (nReturns k), ∃ a ∈ members w k, a.runId = k.first+i ∧
    hitAt w k i = some a ∧ (trace C)[i.val]? = some (encode τ (key a)) ∧
      decode τ (encode τ (key a)) = key a
  runs : ∀ i : Fin (nReturns k), Nonempty (SourceRow w τ k (k.first+i) (tokenAt w τ k i))
  entry : ∀ a ∈ members w k, a.runId = k.first →
    (C.four = true ↔ a.before.length = 4) ∧ (a.before.length = 3 ∨ a.before.length = 4)
  left_width : ∃ r : Run, (runsAt w k)[k.first-2]? = some r ∧ r.size = wid C.first
  right_width : ∃ r : Run, (runsAt w k)[k.last-1]? = some r ∧ r.size = wid (C.tail.getLastD C.first)
  label_image : (labels C).image (decode τ) = used w k
  payment : L4.pay C = chainPay w k
  endpoints : endCount C = realEnds w k

theorem transfer_chain {w : List Letter} (hw : Free 3 w) {τ : List Letter} (ht : τ ∈ triples)
    {k : ChainId} (hk : k ∈ tripleChains w τ) : Represents w τ k (realChain w τ k) := by
  refine ⟨real_valid hw ht hk,by simp [realChain],?_,?_,fun _ ha j => entrance hk ha j,?_,?_,
    real_labels ht hk,real_payment ht hk,endpoint_counts ht hk⟩
  · intro i
    obtain ⟨a,ha,ix⟩ := indexed_member hk i
    refine ⟨a,ha,ix,hit_eq ha ix,?_,decode_encode ht (member_legal hk ha)⟩
    rw [real_trace ht hk]
    simp [List.getElem?_eq_getElem (by simpa using i.isLt : i.val < (List.ofFn
      (fun j : Fin (nReturns k) => tokenAt w τ k j)).length),List.getElem_ofFn,token_eq ha ix]
  · intro i
    obtain ⟨a,ha,ix⟩ := indexed_member hk i
    exact source_row ht hk ha ix
  · obtain ⟨a,ha,ix⟩ := indexed_member hk ⟨0,returns_pos hk⟩
    obtain ⟨x⟩ := source_row ht hk ha ix
    exact ⟨x.left,by simpa using x.left_at,x.left_size⟩
  · have pos := returns_pos hk
    obtain ⟨a,ha,ix⟩ := indexed_member hk ⟨nReturns k-1,by omega⟩
    obtain ⟨x⟩ := source_row ht hk ha ix
    have H : k.first+(nReturns k-1) = k.last := by unfold nReturns at *; omega
    rw [real_last hk]
    exact ⟨x.right,by simpa only [H] using x.right_at,x.right_size⟩

theorem real_disjoint {w τ k l} (hw : Free 3 w) (ht : τ ∈ triples)
    (hk : k ∈ tripleChains w τ) (hl : l ∈ tripleChains w τ) (ne : k ≠ l) :
    Disjoint (labels (realChain w τ k)) (labels (realChain w τ l)) := by
  apply Finset.disjoint_left.mpr
  intro t tk tl
  have K := Finset.mem_image_of_mem (decode τ) tk
  have L := Finset.mem_image_of_mem (decode τ) tl
  rw [real_labels ht hk] at K
  rw [real_labels ht hl] at L
  exact ne (used_unique hw K L)

theorem real_injOn {w τ} (hw : Free 3 w) (ht : τ ∈ triples) :
    Set.InjOn (realChain w τ) (tripleChains w τ : Set ChainId) := by
  intro k hk l hl eq
  by_contra ne
  have d := real_disjoint hw ht hk hl ne
  rw [eq] at d
  have h := returns_pos hl
  have t : (trace (realChain w τ l)).length > 0 := by simpa [trace,realChain] using h
  obtain ⟨m,hm⟩ := List.exists_mem_of_ne_nil _ (List.length_pos_iff.mp t)
  exact Finset.disjoint_left.mp d (List.mem_toFinset.mpr hm) (List.mem_toFinset.mpr hm)

theorem transfer_family {w : List Letter} (hw : Free 3 w) {τ : List Letter} (ht : τ ∈ triples) :
    FamilyOK (realFamily w τ) ∧ loss (realFamily w τ) = tripleLoss w τ ∧
    ends (realFamily w τ) = ∑ k ∈ tripleChains w τ, realEnds w k := by
  have inj := real_injOn hw ht
  refine ⟨⟨?_,?_⟩,?_,?_⟩
  · intro C hC
    obtain ⟨k,hk,rfl⟩ := Finset.mem_image.mp hC
    exact real_valid hw ht hk
  · intro C hC D hD ne
    obtain ⟨k,hk,rfl⟩ := Finset.mem_image.mp hC
    obtain ⟨l,hl,rfl⟩ := Finset.mem_image.mp hD
    exact real_disjoint hw ht hk hl (fun e => ne (congrArg _ e))
  · unfold loss realFamily tripleLoss
    rw [Finset.sum_image inj,← sum_triple_chains]
    congr 1
    exact Finset.sum_congr rfl fun _ hk => real_payment ht hk
  · unfold ends realFamily
    rw [Finset.sum_image inj]
    exact Finset.sum_congr rfl fun _ hk => endpoint_counts ht hk

theorem real_delta {w τ k} (ht : τ ∈ triples) (hk : k ∈ tripleChains w τ) :
    delta (realChain w τ k) = deltaTwo w k := by
  unfold delta deltaTwo
  rw [real_payment ht hk,← real_labels ht hk,Finset.sum_image (fun _ _ _ _ e => decode_injective ht e)]
  rfl

theorem missing_agrees {w τ} (hw : Free 3 w) (ht : τ ∈ triples) :
    (∑ m ∈ Finset.univ \ (realFamily w τ).biUnion labels, weight m) = missingTwo w τ := by
  obtain ⟨ok,lossEq,_⟩ := transfer_family hw ht
  have h := family_balance _ ok
  have e := two_decomposition w hw ht
  have sums : (∑ C ∈ realFamily w τ, delta C) = ∑ k ∈ tripleChains w τ, deltaTwo w k := by
    unfold realFamily
    rw [Finset.sum_image (real_injOn hw ht)]
    exact Finset.sum_congr rfl fun _ hk => real_delta ht hk
  rw [sums,lossEq] at h
  omega

end ZiminF34.L4
