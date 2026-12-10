import ZiminF34.L6.Balance
import ZiminF34.Witness

namespace ZiminF34

theorem upper_bound (w : List Letter) (hw : Free 3 w) : w.length ≤ 1098 := by
  have := L6.loss_ten w hw
  omega

theorem free_prefix (N : Nat) (hN : N ≤ 1098) :
    (witness.take N).length = N ∧ Free 3 (witness.take N) := by
  refine ⟨?_,witness_free.of_factor ⟨[],witness.drop N,?_⟩⟩
  · rw [List.length_take,witness_length]
    omega
  · rw [List.nil_append,List.take_append_drop]

theorem unavoidableAt_iff (N : Nat) : UnavoidableAt N ↔ 1099 ≤ N := by
  constructor
  · intro all
    by_contra tooShort
    obtain ⟨length,free⟩ := free_prefix N (by omega)
    exact free (all _ length)
  · intro long w length
    by_contra free
    have := upper_bound w free
    omega

theorem f_3_4 : IsLeast {N : Nat | UnavoidableAt N} 1099 :=
  ⟨(unavoidableAt_iff 1099).mpr le_rfl,fun N h => (unavoidableAt_iff N).mp h⟩

theorem morphicUnavoidableAt_iff (N : Nat) : MorphicUnavoidableAt N ↔ 1099 ≤ N :=
  (unavoidableAt_iff_morphic N).symm.trans (unavoidableAt_iff N)

theorem f_3_4_morphic : IsLeast {N : Nat | MorphicUnavoidableAt N} 1099 :=
  ⟨(morphicUnavoidableAt_iff 1099).mpr le_rfl,
    fun N h => (morphicUnavoidableAt_iff N).mp h⟩

end ZiminF34
