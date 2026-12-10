import ZiminF34

namespace ZiminF34

-- The two-letter image A = ab in ab·c·ab·d·ab·c·ab.
private def multiA : List Letter := [0,1,2,0,1,3,0,1,2,0,1]

private theorem multiA_instance : Instance 3 multiA :=
  instance_three_iff.mpr ⟨[0,1], [2], [3], by decide, by decide, by decide, rfl⟩

example : checkFree multiA = false := by decide +kernel

example (p : List Letter → ℕ) : covered p 0 multiA ≠ true := by
  intro h
  exact free_of_covered p h ⟨multiA, multiA_instance, [], [], by simp⟩

-- Two touching copies of aba, then the same copies with one intervening letter.
example : Free 3 ([0,1,0,0,1,0] : List Letter) := free_of_checkFree (by decide +kernel)

example : checkFree ([0,1,0,0,0,1,0] : List Letter) = false := by decide +kernel

example : covered (fun _ => 0) 0 ([0,1,0,0,1,0] : List Letter) = true := by decide +kernel
example : covered (fun _ => 0) 0 ([0,1,0,0,0,1,0] : List Letter) = false := by decide +kernel

-- The images may coincide, and three of the available letters may be absent.
example : Instance 3 ([0,0,0,0,0,0,0] : List Letter) :=
  instance_three_iff.mpr ⟨[0], [0], [0], by decide, by decide, by decide, rfl⟩

-- Shifting every candidate lower endpoint excludes the block at position zero.
example : covered (fun b => anchor b + 1) 0 witness = false := by decide +kernel

end ZiminF34
