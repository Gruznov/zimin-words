import Group
import PackedBase

/-! Audit the small lookup tables independently of the records using them. -/
namespace ZiminF38.Pilot.Packed

/-- All 56 admissible leading pairs, including each of their eight output digits. -/
theorem inverse_agrees : ∀ x y z : Fin 8, x ≠ y →
    (inverse x.val y.val >>> (4 * z.val)) % 16 =
      (Group.ren (Group.normal x y) z).val := by
  decide +kernel

/-- The mask is one byte. Its population is the number of set bit positions. -/
theorem pop_agrees : ∀ m : Fin 256, pop m.val =
    ((List.range 8).filter (fun i => m.val.testBit i)).length := by
  decide +kernel

end ZiminF38.Pilot.Packed
