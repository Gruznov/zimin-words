import ZiminF37.L2
import ZiminF37.L7.Final

/-!
# L8 · The exact threshold for seven letters

The prefix supplied by L2 has length exactly `N`, including when `N = 0`.
Above the maximum free length, L7 applies to every word over `Fin 7`.
The morphic statement uses the equivalence established in L1.
-/

namespace ZiminF37

/-- All words of length `N` contain a Z₃ instance precisely from 1,735,693 on. -/
theorem unavoidableAt_iff (N : Nat) : UnavoidableAt N ↔ 1735693 ≤ N := by
  constructor
  · intro h
    by_contra short
    have hN : N ≤ 1735692 := Nat.le_of_lt_succ (Nat.lt_of_not_ge short)
    obtain ⟨len, free⟩ := free_prefix N hN
    exact free (h (witness.take N) len)
  · intro long w len
    by_contra free
    have longer : 1735692 < w.length := len.symm ▸ long
    exact Nat.not_lt_of_ge (upper_bound w free) longer

/-- The same threshold for contiguous nonerasing morphic images of Z₃. -/
theorem morphicUnavoidableAt_iff (N : Nat) : MorphicUnavoidableAt N ↔ 1735693 ≤ N :=
  (unavoidableAt_iff_morphic N).symm.trans (unavoidableAt_iff N)

/-- The least unavoidable length in the recursive formulation. -/
theorem f_3_7 : IsLeast {N : Nat | UnavoidableAt N} 1735693 :=
  ⟨(unavoidableAt_iff 1735693).mpr le_rfl, fun N h => (unavoidableAt_iff N).mp h⟩

/-- The least unavoidable length in the morphic formulation. -/
theorem f_3_7_morphic : IsLeast {N : Nat | MorphicUnavoidableAt N} 1735693 :=
  ⟨(morphicUnavoidableAt_iff 1735693).mpr le_rfl,
    fun N h => (morphicUnavoidableAt_iff N).mp h⟩

end ZiminF37
