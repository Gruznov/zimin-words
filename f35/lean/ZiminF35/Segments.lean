import ZiminF35.Cover

namespace ZiminF35

variable {α : Type*} [DecidableEq α]

/-- Check only the next n starts, retaining the entire suffix at each start. -/
def coveredStarts (anchor : List α → Nat) : Nat → Nat → List α → Bool
  | 0, _, _ | _, _, [] => true
  | n + 1, i, x :: t =>
    (match firstBlock (x :: t) with
      | none => true
      | some b => decide (anchor b ≤ i ∧ i ≤ anchor b + b.length)) &&
    coveredStarts anchor n (i + 1) t

theorem covered_of_starts (anchor : List α → Nat) (n i : Nat) (w : List α)
    (part : coveredStarts anchor n i w = true)
    (rest : covered anchor (i + n) (w.drop n) = true) : covered anchor i w = true := by
  induction n generalizing i w with
  | zero => simpa using rest
  | succ n ih =>
    cases w with
    | nil => rfl
    | cons x t =>
      simp only [coveredStarts, Bool.and_eq_true] at part
      simp only [covered, Bool.and_eq_true]
      exact ⟨part.1, ih (i + 1) t part.2 (by simpa [Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using rest)⟩

end ZiminF35
