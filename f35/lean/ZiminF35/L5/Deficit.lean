import ZiminF35.L4.Final

namespace ZiminF35.L5
open L3 L4

theorem factor_reverse {α} {v w : List α} (h : Factor v w) : Factor v.reverse w.reverse := by
  obtain ⟨a,b,rfl⟩ := h
  exact ⟨b.reverse,a.reverse,by simp [List.append_assoc]⟩

theorem instance_reverse {α} (n : Nat) (v : List α) (hi : Instance n v) : Instance n v.reverse := by
  induction n generalizing v with
  | zero => exact hi.elim
  | succ n ih =>
    cases n with
    | zero => simpa [Instance] using hi
    | succ k =>
      obtain ⟨a,b,h,ne,rfl⟩ := hi
      exact ⟨a.reverse,b.reverse,ih a h,by simpa using ne,by simp [List.append_assoc]⟩

theorem free_reverse {α} {w : List α} {n} (hw : Free n w) : Free n w.reverse := by
  rintro ⟨v,h,f⟩
  exact hw ⟨v.reverse,instance_reverse _ _ h,by simpa using factor_reverse f⟩

theorem weight_ge_nine {m : Mark} (hm : m ∈ marks 3) : 9 ≤ wt m := by
  have W := width_bounds hm (i := 1) (by decide)
  have P := premium_pos (width m 0) (width m 1) (width m 2)
  unfold wt
  omega

theorem small_loss {w τ} (hw : Free 3 w) (ht : τ ∈ orders) (low : orderLoss w τ ≤ 1) :
    (∀ m ∈ classMarks 3 τ, ∃ k ∈ orderChains w τ, m ∈ used w k) ∧
    ∀ k ∈ orderChains w τ, delta w k ≤ 4 ∧ 1 ≤ k.last+1-k.first ∧ k.last+1-k.first ≤ 16 := by
  have eq := quarter_decomposition hw ht
  have nonneg (k) (hk : k ∈ orderChains w τ) := delta_nonneg hw (order_chain_data hk).1
  have total := Finset.sum_nonneg nonneg
  have M := missing_nonneg w τ
  constructor
  · intro m hm
    by_contra miss
    have absent : m ∈ classMarks 3 τ \ (orderChains w τ).biUnion (used w) :=
      Finset.mem_sdiff.mpr ⟨hm,fun h => miss (Finset.mem_biUnion.mp h)⟩
    have ge := weight_ge_nine (Finset.mem_filter.mp hm).1
    have bound : wt m ≤ missingWeight w τ := Finset.single_le_sum (fun j hj => by
      have := weight_ge_nine (Finset.mem_filter.mp (Finset.mem_sdiff.mp hj).1).1
      omega) absent
    omega
  · intro k hk
    have bound := Finset.single_le_sum nonneg hk
    have D : delta w k ≤ 4 := by omega
    obtain ⟨a,ha,ix⟩ := entry_exists (order_chain_data hk).1
    have e := chain_reserve hw (order_chain_data hk).1 ha ix
    have F : ((used w k).card : Int) ≤ 8 := by
      by_cases h : multiplicity w k (key a) ≤ 1
      · have := (e.1 h).2; omega
      · have := (e.2 (by omega)).2; omega
    have N := returns_le_twice_distinct hw k
    rw [member_count (order_chain_data hk).1] at N
    have pos := Finset.card_pos.mpr ⟨a,ha⟩
    rw [member_count (order_chain_data hk).1] at pos
    exact ⟨D,by omega,by omega⟩

end ZiminF35.L5
