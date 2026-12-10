import ZiminF34.L4.Transfer

namespace ZiminF34.L4
open L2 L3

theorem real_low_ends {w : List Letter} (hw : Free 3 w) {τ : List Letter} (ht : τ ∈ triples) :
    (tripleLoss w τ = 0 → ends (realFamily w τ) = 0) ∧
    (tripleLoss w τ ≤ 1 → ends (realFamily w τ) ≤ 2) := by
  obtain ⟨ok,eq,_⟩ := transfer_family hw ht
  exact ⟨fun z => zero_ends _ ok (eq.trans z),fun z => one_ends _ ok (eq ▸ z)⟩

theorem physical_low_ends {w : List Letter} (hw : Free 3 w) {τ : List Letter} (ht : τ ∈ triples) :
    (tripleLoss w τ = 0 → (∑ k ∈ tripleChains w τ, realEnds w k) = 0) ∧
    (tripleLoss w τ ≤ 1 → (∑ k ∈ tripleChains w τ, realEnds w k) ≤ 2) := by
  rw [← (transfer_family hw ht).2.2]
  exact real_low_ends hw ht

end ZiminF34.L4
