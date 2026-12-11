import ZiminF35.L6.Final
import ZiminF35.Witness

namespace ZiminF35

theorem unavoidableAt_iff (N : Nat) : UnavoidableAt N ↔ 10631 ≤ N := by
  constructor
  · intro all
    by_contra tooShort
    obtain ⟨length,free⟩ := free_prefix N (by omega)
    exact free (all _ length)
  · intro long w length
    by_contra free
    have := upper_bound w free
    omega

theorem f_3_5 : IsLeast {N : Nat | UnavoidableAt N} 10631 :=
  ⟨(unavoidableAt_iff 10631).mpr le_rfl,fun N h => (unavoidableAt_iff N).mp h⟩

theorem morphicUnavoidableAt_iff (N : Nat) : MorphicUnavoidableAt N ↔ 10631 ≤ N :=
  (unavoidableAt_iff_morphic N).symm.trans (unavoidableAt_iff N)

theorem f_3_5_morphic : IsLeast {N : Nat | MorphicUnavoidableAt N} 10631 :=
  ⟨(morphicUnavoidableAt_iff 10631).mpr le_rfl,
    fun N h => (morphicUnavoidableAt_iff N).mp h⟩

end ZiminF35
