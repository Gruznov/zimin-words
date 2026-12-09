import ZiminF33.Certificate.Code
import ZiminF33.Certificate.Data

/-!
# The 39 words and where they end

The finite facts about the catalogue that the row checker uses. They are checked once for the whole table.
-/

namespace ZiminF33.Cert

/-- The catalogue of the 39 words. -/
def M : Catalogue Letter := .ofList wordList

theorem M_size : M.size = 39 := rfl

/-- Condition (A1) for all 39 words. -/
theorem M_satisfiesA1 : M.SatisfiesA1 := by decide +kernel

def weight (i : Fin M.size) : ℤ := (weightList[i.val]?.getD 0 : ℕ)

theorem weight_nonneg (i : Fin M.size) : 0 ≤ weight i := Int.ofNat_nonneg _

theorem sum_weight : ∑ i, weight i = 144 := by decide +kernel

theorem natBeq (a b : ℕ) : Nat.beq a b = (a == b) := by
  rw [Bool.eq_iff_iff, Nat.beq_eq, beq_iff_eq]

/-- The `w` bits of `n` from bit `k` on. -/
def bits (n k w : ℕ) : ℕ := Nat.mod (Nat.shiftRight n k) (Nat.pow 2 w)

def weightOf (i : ℕ) : ℕ := bits wordInfo (32 * i) 8
def lengthOf (i : ℕ) : ℕ := bits wordInfo (32 * i + 8) 4
def cubeOf (i : ℕ) : Bool := Nat.beq (bits wordInfo (32 * i + 12) 1) 1

theorem wordInfo_spec : ∀ i : Fin M.size, isCube (M.word i) = cubeOf i ∧
    (M.word i).length = lengthOf i ∧ weight i = weightOf i := by decide +kernel

/-- For every word `4 ^ length` and the code. -/
def wordCodes : List (ℕ × ℕ) := wordList.map fun m => (4 ^ m.length, code m)

theorem wordCodes_eq : wordCodes = wordCodes' := by decide +kernel

/-- The number of the word that ends after the suffix `c` and the letter `x`, or 63. -/
def endAt (c x : ℕ) : ℕ := bits endTable (6 * (3 * c + x)) 6

/-- Among the words `l`, numbered from `k` on, exactly the one with number `e` ends the word `t`. -/
def endCheck (t e : ℕ) : ℕ → List (ℕ × ℕ) → Bool
  | _, [] => true
  | k, p :: l => bif Nat.beq (Nat.mod t p.1) p.2 then Nat.beq e k && endCheck t e (k + 1) l
      else !Nat.beq e k && endCheck t e (k + 1) l

theorem endCheck_spec {t e k : ℕ} {l : List (ℕ × ℕ)} (h : endCheck t e k l = true) {i : ℕ}
    (hi : i < l.length) : (t % l[i].1 == l[i].2) = (e == k + i) := by
  induction l generalizing k i with
  | nil => simp at hi
  | cons p l ih =>
    have h' : (t % p.1 == p.2) = (e == k) ∧ endCheck t e (k + 1) l = true := by
      rw [endCheck, natBeq, natBeq, show Nat.mod t p.1 = t % p.1 from rfl] at h
      cases h1 : t % p.1 == p.2 <;> cases h2 : e == k <;> simp_all
    cases i with
    | zero => exact h'.1
    | succ i =>
      rw [show k + (i + 1) = k + 1 + i by omega]
      exact ih h'.2 (by simpa using hi)

/-- The check for `n` suffix codes from `c` on and all three letters. -/
def endCheckRange : ℕ → ℕ → Bool
  | 0, _ => true
  | n + 1, c => (!validSuffix 5 c ||
      (endCheck (4 * c + 1) (endAt c 0) 0 wordCodes' && endCheck (4 * c + 2) (endAt c 1) 0 wordCodes' &&
        endCheck (4 * c + 3) (endAt c 2) 0 wordCodes')) && endCheckRange n (c + 1)

theorem endCheckRange_spec {n a : ℕ} (h : endCheckRange n a = true) {c : ℕ} (h1 : a ≤ c)
    (h2 : c < a + n) (hv : validSuffix 5 c = true) (x : Letter) :
    endCheck (4 * c + x + 1) (endAt c x) 0 wordCodes' = true := by
  induction n generalizing a with
  | zero => omega
  | succ n ih =>
    simp only [endCheckRange, Bool.and_eq_true] at h
    rcases Nat.eq_or_lt_of_le h1 with rfl | h1
    · obtain ⟨h, -⟩ := h
      simp only [hv, Bool.not_true, Bool.false_or, Bool.and_eq_true] at h
      match x with
      | 0 => exact h.1.1
      | 1 => exact h.1.2
      | 2 => exact h.2
    · exact ih h.2 h1 (by omega)

theorem endCheck_0 : endCheckRange 256 0 = true := by decide +kernel
theorem endCheck_1 : endCheckRange 256 256 = true := by decide +kernel
theorem endCheck_2 : endCheckRange 256 512 = true := by decide +kernel
theorem endCheck_3 : endCheckRange 256 768 = true := by decide +kernel

/-- The arithmetic of suffix codes describes the remembered suffix, and `endAt` the words that end. -/
theorem suffix_spec {c : ℕ} (hc : c < 1024) (hv : validSuffix 5 c = true) (x : Letter) :
    let t := decodeSuffix 5 c ++ [x]
    decodeSuffix 5 ((4 * c + x + 1) % 1024) = t.drop (t.length - 5) ∧
      ∀ i : Fin M.size, (M.word i).isSuffixOf t = (endAt c x == i) := by
  intro t
  have ht : code t = 4 * c + x + 1 := by rw [code_concat, code_decode hv]
  refine ⟨?_, fun i => ?_⟩
  · rw [← ht, show 1024 = 4 ^ 5 from rfl, code_mod]
    exact decode_code (by rw [List.length_drop]; omega)
  · have h : endCheck (4 * c + x + 1) (endAt c x) 0 wordCodes = true := by
      rw [wordCodes_eq]
      rcases Nat.lt_or_ge c 256 with h | h
      · exact endCheckRange_spec endCheck_0 (by omega) (by omega) hv x
      rcases Nat.lt_or_ge c 512 with h | h
      · exact endCheckRange_spec endCheck_1 (by omega) (by omega) hv x
      rcases Nat.lt_or_ge c 768 with h | h
      · exact endCheckRange_spec endCheck_2 (by omega) (by omega) hv x
      · exact endCheckRange_spec endCheck_3 (by omega) (by omega) hv x
    have h := endCheck_spec h (i := i) (by rw [wordCodes, List.length_map]; exact i.isLt)
    simp only [wordCodes, List.getElem_map, Nat.zero_add] at h
    rw [← h, Bool.eq_iff_iff, List.isSuffixOf_iff_suffix, suffix_iff_code, beq_iff_eq, ht]
    rfl

end ZiminF33.Cert
