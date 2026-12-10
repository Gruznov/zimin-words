import ZiminF34.CheckFree

namespace ZiminF34

variable {α : Type*} [DecidableEq α]

/-- Shortest prefix ending in x, if there is one. -/
def through (x : α) : List α → Option (List α)
  | [] => none
  | y :: t => if y = x then some [y] else (through x t).map (y :: ·)

/-- Shortest prefix xBx with nonempty B. -/
def firstBlock : List α → Option (List α)
  | x :: y :: t => (through x t).map (fun r => x :: y :: r)
  | _ => none

private theorem through_return (x : α) (mid : List α) :
    ∃ r : List α, r.length ≤ mid.length + 1 ∧
      ∀ tail, through x (mid ++ x :: tail) = some r := by
  induction mid with
  | nil => exact ⟨[x], by simp, by simp [through]⟩
  | cons y ys ih =>
    by_cases h : y = x
    · exact ⟨[y], by simp, by simp [through, h]⟩
    · obtain ⟨r, hr, he⟩ := ih
      exact ⟨y :: r, by simp; omega, by simp [through, h, he]⟩

/-- Two occurrences of xBx choose the same short prefix irrespective of what follows. -/
private theorem firstBlock_return (x y : α) (mid : List α) :
    ∃ b : List α, b.length ≤ mid.length + 3 ∧
      ∀ tail, firstBlock (x :: y :: (mid ++ x :: tail)) = some b := by
  obtain ⟨r, hr, he⟩ := through_return x mid
  exact ⟨x :: y :: r, by simp; omega, by simp [firstBlock, he]⟩

/-- A certificate supplies one interval of width |b| for every block b.
    Test every starting position in the word against its interval. -/
def covered (anchor : List α → ℕ) : ℕ → List α → Bool
  | _, [] => true
  | i, x :: t =>
    (match firstBlock (x :: t) with
      | none => true
      | some b => decide (anchor b ≤ i ∧ i ≤ anchor b + b.length)) &&
    covered anchor (i + 1) t

private theorem covered_suffix {anchor : List α → ℕ} (u t : List α) (i : ℕ)
    (h : covered anchor i (u ++ t) = true) : covered anchor (i + u.length) t = true := by
  induction u generalizing i with
  | nil => simpa using h
  | cons x u ih =>
    simp only [List.cons_append, covered, Bool.and_eq_true] at h
    simpa [Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using ih (i + 1) h.2

private theorem inside_interval {anchor : List α → ℕ} {i : ℕ} {w b : List α}
    (h : covered anchor i w = true) (hb : firstBlock w = some b) :
    anchor b ≤ i ∧ i ≤ anchor b + b.length := by
  cases w with
  | nil => simp [firstBlock] at hb
  | cons x t =>
    simp only [covered, hb, Bool.and_eq_true, decide_eq_true_eq] at h
    exact h.1

theorem free_of_covered {w : List α} (anchor : List α → ℕ)
    (h : covered anchor 0 w = true) : Free 3 w := by
  rw [Free, contains_three_iff]
  rintro ⟨x, B, C, hB, hC, u, v, rfl⟩
  obtain ⟨y, mid, rfl⟩ := List.exists_cons_of_ne_nil hB
  let block := x :: y :: (mid ++ [x])
  have hw : u ++ ([x] ++ y :: mid ++ [x] ++ C ++ [x] ++ y :: mid ++ [x]) ++ v =
      u ++ (block ++ C ++ (block ++ v)) := by simp [block, List.append_assoc]
  rw [hw] at h
  have h₁ := covered_suffix u _ 0 h
  have h₂ := covered_suffix (block ++ C) (block ++ v) _ (by simpa [List.append_assoc] using h₁)
  obtain ⟨b, hb, he⟩ := firstBlock_return x y mid
  have first : firstBlock (block ++ C ++ (block ++ v)) = some b := by
    simpa [block, List.append_assoc] using he (C ++ (block ++ v))
  have second : firstBlock (block ++ v) = some b := by
    simpa [block, List.append_assoc] using he v
  obtain ⟨lo, _⟩ := inside_interval h₁ first
  obtain ⟨_, hi⟩ := inside_interval h₂ second
  have hc := List.length_pos_iff.mpr hC
  simp [block] at hi
  omega

end ZiminF34
