import ZiminF35.Words

/-!
# The window lemma (Lemma 2.3)

Two copies of a `Zₙ`-instance separated by at least one letter give `Zₙ₊₁`. The strict inequality
is needed: at distance exactly `|v|` the copies touch and form `vv`.
-/

namespace ZiminF35

variable {α : Type*}

/-- Lemma 2.3, first part. -/
theorem separated_occurrences {n : ℕ} (hn : 1 ≤ n) {v w : List α} {p q : ℕ} (hv : Instance n v)
    (hp : OccursAt v w p) (hq : OccursAt v w q) (gap : p + v.length < q) :
    Contains (n + 1) w := by
  obtain ⟨a, b, hw, rfl⟩ := hp
  obtain ⟨a', b', hw', rfl⟩ := hq
  have hpre : a ++ v <+: a' := by
    refine List.prefix_of_prefix_length_le (l₃ := w) ⟨b, hw.symm⟩ ⟨v ++ b', ?_⟩ ?_
    · rw [hw', List.append_assoc]
    · rw [List.length_append]; omega
  obtain ⟨c, rfl⟩ := hpre
  have hc : c ≠ [] := by
    rintro rfl
    simp at gap
  exact ⟨v ++ c ++ v, (instance_succ_iff hn).mpr ⟨v, c, hv, hc, rfl⟩, a, b', by
    rw [hw']; simp [List.append_assoc]⟩

/-- In a `Zₙ₊₁`-free word no occurrence of a `Zₙ`-instance starts later than `|v|` positions after
another one. The right end is included. -/
theorem window_bound {n : ℕ} (hn : 1 ≤ n) {v w : List α} {p q : ℕ} (hw : Free (n + 1) w)
    (hv : Instance n v) (hp : OccursAt v w p) (hq : OccursAt v w q) : q ≤ p + v.length :=
  not_lt.mp fun gap => hw (separated_occurrences hn hv hp hq gap)

/-- Lemma 2.3, second part: if `s` is the leftmost occurrence, all occurrences start in the closed
interval `[s, s + |v|]`. -/
theorem occurrences_in_window {n : ℕ} (hn : 1 ≤ n) {v w : List α} {s : ℕ} (hw : Free (n + 1) w)
    (hv : Instance n v) (hs : OccursAt v w s) (left : ∀ q, OccursAt v w q → s ≤ q) :
    ∀ q, OccursAt v w q → s ≤ q ∧ q ≤ s + v.length :=
  fun q hq => ⟨left q hq, window_bound hn hw hv hs hq⟩

end ZiminF35
