import ZiminF35.L2.Tree

namespace ZiminF35.L2

set_option maxRecDepth 8192 in
theorem all_roots : ∀ (p : Fin 4) (a b : Bool), tree a 16 0 (initial p a b) = true := by
  decide +kernel

theorem classify {c : Chain} (h : c.Admissible) :
    ∃ t, c.run = some t ∧ forwardPay c.first t ≤ t.weightsF ∧ reversePay t ≤ t.weightsR ∧
    (c.profile.f ≤ 4 → c.rest.length ≤ 9) ∧ (c.profile.f = 0 → c.profile.r ≤ 8) ∧
    (c.profile.f ≤ 4 → c.profile.r ≤ 8 → c.profile ∈ catalog) := by
  obtain ⟨pos,len,has⟩ := h
  cases he : c.run with
  | none => simp [he] at has
  | some t =>
    have g := tree_sound 16 0 _ (all_roots c.phase c.first c.second) c.rest len he
    rcases g with zero | good
    · change 0 + c.rest.length = 0 at zero; omega
    · exact ⟨t,rfl,by simpa [Chain.profile,he] using good⟩

end ZiminF35.L2
