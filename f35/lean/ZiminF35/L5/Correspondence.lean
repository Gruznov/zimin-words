import ZiminF35.L5.Band
import ZiminF35.L5.Deficit

namespace ZiminF35.L5
open L3 L4

theorem morphic_reverse {α} {n} (hn : 1 ≤ n) {w : List α} (h : MorphicInstance n w) : MorphicInstance n w.reverse :=
  (instance_iff_morphic hn).mp (instance_reverse _ _ ((instance_iff_morphic hn).mpr h))

private def indexEquiv {w k} (hk : k ∈ chains w 3) : Fin (countSteps k) ≃ {a // a ∈ members w k} where
  toFun i := ⟨_,(read_at hk i.isLt).1⟩
  invFun a := ⟨a.val.runId-k.first,by
    obtain ⟨o⟩ := scan_origin (mem_members.mp a.property).1
    have H := o.maximal_chain.right; have L := o.maximal_chain.left
    rw [(mem_members.mp a.property).2] at H L
    unfold countSteps; omega⟩
  left_inv i := by apply Fin.ext; have H := (read_at hk i.isLt).2; dsimp; omega
  right_inv a := by
    apply Subtype.ext
    obtain ⟨o⟩ := scan_origin (mem_members.mp a.property).1
    have L := o.maximal_chain.left; have H := o.maximal_chain.right
    rw [(mem_members.mp a.property).2] at L H
    exact read_unique hk (i:=a.val.runId-k.first) a.property (by unfold countSteps; omega) (by omega)

def chargeEquiv {w k} (hk : k ∈ chains w 3) : {a // a ∈ members w k} ≃ {b // b ∈ members w.reverse (opposite w k)} :=
  (indexEquiv hk).symm.trans (Fin.revPerm.trans ((finCongr (opposite_count hk).symm).trans (indexEquiv (opposite_chain hk))))

theorem chargeEquiv_mark {w k} (hk : k ∈ chains w 3) (a : {a // a ∈ members w k}) :
    key (chargeEquiv hk a).val = reflectMark (key a.val) := by
  let i := (indexEquiv hk).symm a
  have eq := congrArg Subtype.val ((indexEquiv hk).apply_symm_apply a)
  change read w k i.val = a.val at eq
  change key (read w.reverse (opposite w k) (Fin.rev i).val) = _
  rw [← eq]; apply mirror_read hk
  change i.val + (countSteps k - (i.val+1)) + 1 = countSteps k
  have := i.isLt; omega

theorem small_distinct {w τ k g} (hw : Free 3 w) (ht : τ ∈ orders) (low : orderLoss w τ ≤ 1) (hk : k ∈ orderChains w τ)
    (hg : g ∈ members w k) (idx : g.runId=k.first) :
    (multiplicity w k (key g) ≤ 1 → (used w k).card ≤ 5) ∧ (1 < multiplicity w k (key g) → (used w k).card ≤ 8) := by
  have d := ((small_loss hw ht low).2 k hk).1
  have H := chain_reserve hw (order_chain_data hk).1 hg idx
  constructor
  · intro h; have := (H.1 h).2; omega
  · intro h; have := (H.2 h).2; omega

end ZiminF35.L5
