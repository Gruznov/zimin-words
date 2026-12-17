import ZiminF37.Words

/-!
# L6 · freeness of the reversed word

The accepted semantics `ZiminF37.Free n w` is `¬ ∃ v, Instance n v ∧ Factor v w`. A factor of `w`
reversed is a factor of `w.reverse`, and the reversal of a `Zₙ`-instance `v c v` is the instance
`v.reverse c.reverse v.reverse`. Hence freeness passes to the reversed word, over any alphabet and
for every `n`. Ported from `ZiminF36/L6/Reverse.lean`. The first three lemmas originated in
`ZiminF35/L5/Deficit.lean`.
-/

namespace ZiminF37.L6

theorem factor_reverse {α : Type*} {v w : List α} (h : Factor v w) : Factor v.reverse w.reverse := by
  obtain ⟨a, b, rfl⟩ := h
  exact ⟨b.reverse, a.reverse, by simp [List.append_assoc]⟩

theorem instance_reverse {α : Type*} (n : Nat) (v : List α) (hi : Instance n v) :
    Instance n v.reverse := by
  induction n generalizing v with
  | zero => exact hi.elim
  | succ n ih =>
    cases n with
    | zero => simpa [Instance] using hi
    | succ k =>
      obtain ⟨a, b, h, ne, rfl⟩ := hi
      exact ⟨a.reverse, b.reverse, ih a h, by simpa using ne, by simp [List.append_assoc]⟩

/-- A word avoiding `Zₙ` has a reversal avoiding `Zₙ`. -/
theorem free_reverse {α : Type*} {n : Nat} {w : List α} (hw : Free n w) : Free n w.reverse := by
  rintro ⟨v, h, f⟩
  exact hw ⟨v.reverse, instance_reverse _ _ h, by simpa using factor_reverse f⟩

/-- Freeness is invariant under reversal (by double reversal). -/
theorem free_reverse_iff {α : Type*} {n : Nat} {w : List α} : Free n w.reverse ↔ Free n w :=
  ⟨fun h => by simpa using free_reverse h, free_reverse⟩

end ZiminF37.L6
