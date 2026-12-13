import ZiminF36.Cover

namespace ZiminF36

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


/-- A certificate for a bounded buffer. An unfinished scan is always rejected. -/
def strictStarts (anchor : List α → Nat) : Nat → Nat → List α → Bool
  | 0, _, _ => true
  | _ + 1, _, [] => false
  | n + 1, i, x :: t =>
    (match firstBlock (x :: t) with
      | none => false
      | some b => decide (anchor b ≤ i ∧ i ≤ anchor b + b.length)) &&
    strictStarts anchor n (i + 1) t

theorem through_some_append {x : α} {u r : List α} (hu : through x u = some r)
    (v : List α) : through x (u ++ v) = some r := by
  induction u generalizing r with
  | nil => simp [through] at hu
  | cons a t ih =>
    by_cases h : a = x
    · simpa [through, h] using hu
    · cases e : through x t with
      | none => simp [through, h, e] at hu
      | some s =>
        have he := ih e
        simpa [through, h, e, he] using hu

theorem firstBlock_some_append {u b : List α} (hu : firstBlock u = some b)
    (v : List α) : firstBlock (u ++ v) = some b := by
  cases u with
  | nil => simp [firstBlock] at hu
  | cons x u =>
    cases u with
    | nil => simp [firstBlock] at hu
    | cons y t =>
      cases e : through x t with
      | none => simp [firstBlock, e] at hu
      | some s =>
        have he := through_some_append e v
        simpa [firstBlock, e, he] using hu

/-- All n starts have complete information even if an arbitrary tail is appended. -/
theorem coveredStarts_of_strict {anchor : List α → Nat} (n i : Nat) (u v : List α)
    (h : strictStarts anchor n i u = true) :
    coveredStarts anchor n i (u ++ v) = true := by
  induction n generalizing i u with
  | zero => simp [coveredStarts]
  | succ n ih =>
    cases u with
    | nil => simp [strictStarts] at h
    | cons x t =>
      simp only [strictStarts, Bool.and_eq_true] at h
      cases hb : firstBlock (x :: t) with
      | none => simp [hb] at h
      | some b =>
        have he := firstBlock_some_append hb v
        change firstBlock (x :: (t ++ v)) = some b at he
        simp only [List.cons_append, coveredStarts, he, Bool.and_eq_true]
        exact ⟨by simpa only [hb] using h.1, ih (i + 1) t h.2⟩

theorem coveredStarts_compose (anchor : List α → Nat) (n m i : Nat) (w : List α)
    (first : coveredStarts anchor n i w = true)
    (next : coveredStarts anchor m (i + n) (w.drop n) = true) :
    coveredStarts anchor (n + m) i w = true := by
  induction n generalizing i w with
  | zero => simpa [coveredStarts] using next
  | succ n ih =>
    cases w with
    | nil => simp [Nat.succ_add, coveredStarts]
    | cons x t =>
      simp only [coveredStarts, Bool.and_eq_true] at first
      rw [Nat.succ_add]
      simp only [coveredStarts, Bool.and_eq_true]
      exact ⟨first.1, ih (i + 1) t first.2
        (by simpa [Nat.add_assoc, Nat.add_left_comm, Nat.add_comm] using next)⟩

end ZiminF36
