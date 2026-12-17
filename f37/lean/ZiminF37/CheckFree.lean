import ZiminF37.Normal

/-!
# A checker for `Z₃`-free words

By `contains_three_iff` a word contains `Z₃` iff some block `xBx` of length `L ≥ 3` occurs at two
positions at distance `d > L`. `checkFree` goes through all pairs of positions at distance `d ≥ 4` and
walks along both copies as long as the letters agree. It rejects the word when it meets the first letter
`x` again at a place `i` with `2 ≤ i ≤ d - 2`, that is, when a block of length `L = i + 1` with
`3 ≤ L < d` has been matched completely. The second copy may end at the last letter of the word.
Only soundness is proved, which is what the lower bound needs.
-/

namespace ZiminF37

variable {α : Type*} [DecidableEq α]

/-- Walk along two words for at most `g` letters, as long as they agree; `false` if `x` is met. -/
def scanPair (x : α) : ℕ → List α → List α → Bool
  | g + 1, a :: s, b :: t => bif a == b then !(a == x) && scanPair x g s t else true
  | _, _, _ => true

/-- No block is repeated at the starts of `t` and `u`, whose distance is `d`. -/
def checkPair (d : ℕ) : List α → List α → Bool
  | a :: a' :: s, b :: b' :: t => bif a == b && a' == b' then scanPair a (d - 3) s t else true
  | _, _ => true

/-- `checkPair` for `t` and all suffixes of `u`; the first one has distance `d`. -/
def checkFrom (t : List α) : ℕ → List α → Bool
  | _, [] => true
  | d, b :: u => checkPair d t (b :: u) && checkFrom t (d + 1) u

def checkFree : List α → Bool
  | [] => true
  | a :: t => checkFrom (a :: t) 4 ((a :: t).drop 4) && checkFree t

theorem scanPair_eq_false (x : α) (B r s : List α) {g : ℕ} (hg : B.length < g) :
    scanPair x g (B ++ x :: r) (B ++ x :: s) = false := by
  induction B generalizing g with
  | nil =>
    obtain ⟨g, rfl⟩ : ∃ k, g = k + 1 := ⟨g - 1, by simp at hg; omega⟩
    simp [scanPair]
  | cons c B ih =>
    rw [List.length_cons] at hg
    obtain ⟨g, rfl⟩ : ∃ k, g = k + 1 := ⟨g - 1, by omega⟩
    simp [scanPair, ih (g := g) (by omega)]

theorem checkFrom_spec {t u : List α} {d : ℕ} (h : checkFrom t d u = true) {j : ℕ}
    (hj : j < u.length) : checkPair (d + j) t (u.drop j) = true := by
  induction u generalizing d j with
  | nil => simp at hj
  | cons b u ih =>
    simp only [checkFrom, Bool.and_eq_true] at h
    cases j with
    | zero => exact h.1
    | succ j =>
      rw [List.drop_succ_cons, show d + (j + 1) = d + 1 + j by omega]
      exact ih h.2 (by simpa using hj)

theorem checkFree_append {u t : List α} (h : checkFree (u ++ t) = true) : checkFree t = true := by
  induction u with
  | nil => exact h
  | cons a u ih =>
    rw [List.cons_append, checkFree, Bool.and_eq_true] at h
    exact ih h.2

/-- **Soundness**, over any alphabet. -/
theorem free_of_checkFree {w : List α} (h : checkFree w = true) : Free 3 w := by
  rw [Free, contains_three_iff]
  rintro ⟨x, B, C, hB, hC, u, v, rfl⟩
  obtain ⟨y, B, rfl⟩ := List.exists_cons_of_ne_nil hB
  have hC := List.length_pos_iff.mpr hC
  rw [List.append_assoc] at h
  have h := checkFree_append h
  -- the word from the first copy on, and from the second copy on
  have e₁ : [x] ++ y :: B ++ [x] ++ C ++ [x] ++ y :: B ++ [x] ++ v =
      x :: y :: (B ++ x :: (C ++ x :: y :: (B ++ x :: v))) := by simp [List.append_assoc]
  have e₂ : (x :: y :: (B ++ x :: (C ++ x :: y :: (B ++ x :: v)))).drop (4 + (B.length + C.length - 1)) =
      x :: y :: (B ++ x :: v) := by
    rw [show x :: y :: (B ++ x :: (C ++ x :: y :: (B ++ x :: v))) =
      (x :: y :: (B ++ x :: C)) ++ x :: y :: (B ++ x :: v) by simp [List.append_assoc]]
    exact List.drop_left' (by simp; omega)
  rw [e₁, checkFree, Bool.and_eq_true] at h
  have h := checkFrom_spec h.1 (j := B.length + C.length - 1) (by simp; omega)
  rw [List.drop_drop, e₂] at h
  simp only [checkPair, beq_self_eq_true, Bool.and_self, cond_true] at h
  rw [scanPair_eq_false x B _ _ (by omega)] at h
  cases h

end ZiminF37
