import ZiminF36.L2
import ZiminF36.L7.Final

/-!
# L8 · the exact threshold f(3,6) = 125275

The two independently accepted branches meet here.

* Lower branch (L1–L2): `free_prefix N hN` gives, for every `N ≤ 125274`, the prefix of the fixed
  six-letter witness of length exactly `N` together with its freedom from `Z₃`.
* Upper branch (L3–L7): `upper_bound w hw` bounds the length of an arbitrary `w : List (Fin 6)` with
  the single hypothesis `Free 3 w` by `125274`.

`UnavoidableAt N` says that every word of length `N` over `Fin 6` contains a contiguous image of
`ABACABA` with nonempty, possibly equal images. The recursive and the morphic formulations are
connected by `unavoidableAt_iff_morphic` from L1. No statement below carries positivity or other
extra hypotheses; both equivalences hold for every natural `N`, including `N = 0`.

The four proofs follow the accepted five-letter module `ZiminF35.Exact` (f35-v1.0,
f35/lean/ZiminF35/Exact.lean) with the six-letter threshold and names.
-/

namespace ZiminF36

/-- Every word of length `N` over six letters contains `Z₃` exactly when `125275 ≤ N`. -/
theorem unavoidableAt_iff (N : Nat) : UnavoidableAt N ↔ 125275 ≤ N := by
  constructor
  · intro all
    by_contra tooShort
    obtain ⟨length, free⟩ := free_prefix N (by omega)
    exact free (all _ length)
  · intro long w length
    by_contra free
    have := upper_bound w free
    omega

/-- The same threshold for nonerasing morphic images of `Z₃`. -/
theorem morphicUnavoidableAt_iff (N : Nat) : MorphicUnavoidableAt N ↔ 125275 ≤ N :=
  (unavoidableAt_iff_morphic N).symm.trans (unavoidableAt_iff N)

/-- `f(3,6) = 125275`: the least length at which `Z₃` is unavoidable over six letters. -/
theorem f_3_6 : IsLeast {N : Nat | UnavoidableAt N} 125275 :=
  ⟨(unavoidableAt_iff 125275).mpr le_rfl, fun N h => (unavoidableAt_iff N).mp h⟩

/-- `f(3,6) = 125275` in the morphic formulation. -/
theorem f_3_6_morphic : IsLeast {N : Nat | MorphicUnavoidableAt N} 125275 :=
  ⟨(morphicUnavoidableAt_iff 125275).mpr le_rfl,
    fun N h => (morphicUnavoidableAt_iff N).mp h⟩

end ZiminF36
