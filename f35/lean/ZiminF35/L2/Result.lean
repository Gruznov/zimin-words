import ZiminF35.L2.Reference
import ZiminF35.L2.Classification
import ZiminF35.L2.Budgets

namespace ZiminF35.L2

theorem chain_facts {c : Chain} (h : c.Legal) :
    4 * (lengthOf c.first + midSum c.labels) ≤ weightSum weightF c.labels ∧
    4 * (lengthOf (c.rest.getLastD c.second) + midSum c.labels) ≤ weightSum weightR c.labels ∧
    (c.direct.f ≤ 4 → c.rest.length ≤ 9) ∧ (c.direct.f = 0 → c.direct.r ≤ 8) ∧
    (c.direct.f ≤ 4 → c.direct.r ≤ 8 → c.direct ∈ catalog) := by
  obtain ⟨adm,agree,t,ht,wf,wr,mid,last⟩ := reference_agreement c h
  obtain ⟨s,hs,hf,hr,cut,zero,mem⟩ := classify adm
  rw [ht] at hs
  cases hs
  exact ⟨by simpa [forwardPay,wf,mid] using hf,by simpa [reversePay,wr,mid,last] using hr,
    agree ▸ cut,agree ▸ zero,agree ▸ mem⟩

private theorem component_le (p : Profile) (ps : List Profile) (h : p ∈ ps) :
    p.f ≤ sumF ps ∧ p.r ≤ sumR ps := by
  induction ps with
  | nil => simp at h
  | cons q qs ih =>
    rcases List.mem_cons.mp h with rfl | h
    · simp [sumF,sumR]
    · have hp := ih h
      simp only [sumF,sumR,List.map_cons,List.sum_cons] at *
      omega

/-- All families use the same bit numbering. Bounds are on costs from the actual
length sequences and phases; no search table or certificate premise is needed. -/
theorem cover_four (cs : List Chain) (legal : ∀ c ∈ cs, c.Legal)
    (disjoint : Separate (cs.map Chain.direct)) (covered : union (cs.map Chain.direct) = full)
    (budget : sumF (cs.map Chain.direct) ≤ 4) : 9 ≤ sumR (cs.map Chain.direct) := by
  by_contra! low
  have members : ∀ p ∈ cs.map Chain.direct, p ∈ catalog := by
    intro p hp
    obtain ⟨c,hc,rfl⟩ := List.mem_map.mp hp
    have le := component_le _ _ hp
    exact (chain_facts (legal c hc)).2.2.2.2 (by omega) (by omega)
  exact rejects_sound 32 _ members disjoint 4 8 budget (by omega) (covered ▸ reject_four)

/-- The zero-forward conclusion needed by L5, proved before imposing the
individual reverse-cost cutoff on members of the family. -/
theorem cover_zero (cs : List Chain) (legal : ∀ c ∈ cs, c.Legal)
    (disjoint : Separate (cs.map Chain.direct)) (covered : union (cs.map Chain.direct) = full)
    (budget : sumF (cs.map Chain.direct) = 0) : 13 ≤ sumR (cs.map Chain.direct) := by
  by_contra! low
  have members : ∀ p ∈ cs.map Chain.direct, p ∈ catalog := by
    intro p hp
    obtain ⟨c,hc,rfl⟩ := List.mem_map.mp hp
    have le := component_le _ _ hp
    have zero : c.direct.f = 0 := by omega
    have facts := chain_facts (legal c hc)
    exact facts.2.2.2.2 (by omega) (facts.2.2.2.1 zero)
  exact rejects_sound 32 _ members disjoint 0 12 (by omega) (by omega) (covered ▸ reject_zero)

end ZiminF35.L2
