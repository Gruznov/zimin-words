import Mathlib.Algebra.BigOperators.Fin
import ZiminF33.Automaton.Data

/-!
# Words as numbers

A ternary word is written in base 4 with the digits `1, 2, 3`. So different words have different codes,
and the last `L` letters of a word are the remainder of its code modulo `4 ^ L`.
-/

namespace ZiminF33.Cert

def code (u : List Letter) : ℕ := u.foldl (fun n x => 4 * n + x + 1) 0

theorem code_concat (u : List Letter) (x : Letter) : code (u ++ [x]) = 4 * code u + x + 1 := by
  simp [code]

theorem code_append (u v : List Letter) : code (u ++ v) = code u * 4 ^ v.length + code v := by
  induction v using List.reverseRecOn with
  | nil => simp [code]
  | append_singleton v x ih =>
    rw [← List.append_assoc, code_concat, ih, code_concat, List.length_append, List.length_singleton,
      pow_succ]
    have : code u * (4 ^ v.length * 4) = 4 * (code u * 4 ^ v.length) := by
      rw [← Nat.mul_assoc, Nat.mul_comm]
    omega

theorem code_lt (u : List Letter) : code u < 4 ^ u.length := by
  induction u using List.reverseRecOn with
  | nil => simp [code]
  | append_singleton u x ih =>
    rw [code_concat, List.length_append, List.length_singleton, pow_succ]
    omega

theorem code_injective {u v : List Letter} (h : code u = code v) : u = v := by
  induction u using List.reverseRecOn generalizing v with
  | nil =>
    rcases List.eq_nil_or_concat v with rfl | ⟨v, y, rfl⟩
    · rfl
    · rw [List.concat_eq_append, code_concat] at h
      simp [code] at h
  | append_singleton u x ih =>
    rcases List.eq_nil_or_concat v with rfl | ⟨v, y, rfl⟩
    · rw [code_concat] at h
      simp [code] at h
    · rw [List.concat_eq_append, code_concat, code_concat] at *
      rw [ih (v := v) (by omega), show x = y from Fin.ext (by omega)]

/-- The last `L` letters. -/
theorem code_mod (t : List Letter) (L : ℕ) : code t % 4 ^ L = code (t.drop (t.length - L)) := by
  by_cases hL : L ≤ t.length
  · conv_lhs => rw [← List.take_append_drop (t.length - L) t, code_append]
    have hl : (t.drop (t.length - L)).length = L := by rw [List.length_drop]; omega
    have := code_lt (t.drop (t.length - L))
    rw [hl] at this ⊢
    rw [Nat.add_comm, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt this]
  · rw [show t.length - L = 0 by omega, List.drop_zero]
    exact Nat.mod_eq_of_lt ((code_lt t).trans_le (Nat.pow_le_pow_right (by omega) (by omega)))

theorem suffix_iff_code {m t : List Letter} : m <:+ t ↔ code t % 4 ^ m.length = code m := by
  rw [code_mod, List.suffix_iff_eq_drop]
  exact ⟨fun h => congrArg code h.symm, fun h => (code_injective h).symm⟩

/-- The letters of a suffix code, the inverse of `code`. The first argument bounds
the length. -/
def decodeSuffix : ℕ → ℕ → List Letter
  | 0, _ => []
  | k + 1, c => bif c == 0 then [] else decodeSuffix k (c / 4) ++ [Fin.ofNat' 3 (c % 4 - 1)]

/-- No digit `0` inside. -/
def validSuffix : ℕ → ℕ → Bool
  | 0, c => c == 0
  | k + 1, c => c == 0 || (c % 4 != 0 && validSuffix k (c / 4))

theorem decode_code {u : List Letter} {k : ℕ} (h : u.length ≤ k) : decodeSuffix k (code u) = u := by
  induction u using List.reverseRecOn generalizing k with
  | nil => cases k <;> rfl
  | append_singleton u x ih =>
    rw [List.length_append, List.length_singleton] at h
    obtain ⟨k, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
    rw [code_concat, decodeSuffix, show (4 * code u + x + 1 == 0) = false from rfl, cond_false,
      show (4 * code u + x + 1) / 4 = code u by omega, ih (by omega)]
    congr 2
    refine Fin.ext ?_
    show ((4 * code u + x + 1) % 4 - 1) % 3 = x
    omega

theorem code_decode {c k : ℕ} (h : validSuffix k c = true) : code (decodeSuffix k c) = c := by
  induction k generalizing c with
  | zero =>
    obtain rfl : c = 0 := by simpa [validSuffix] using h
    rfl
  | succ k ih =>
    by_cases hc : c = 0
    · subst hc; rfl
    · simp only [validSuffix, Bool.or_eq_true, beq_iff_eq, hc, false_or, Bool.and_eq_true,
        bne_iff_ne] at h
      have hc' : (c == 0) = false := by simpa using hc
      rw [decodeSuffix, hc', cond_false, code_concat, ih h.2]
      show 4 * (c / 4) + (c % 4 - 1) % 3 + 1 = c
      omega

end ZiminF33.Cert
