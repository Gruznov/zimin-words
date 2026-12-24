import NormBridge
import LocalDefs
import Packed

/-! The normalized address is a function of the orbit. Only the implication
from equal norms to equal addresses is needed for rejecting collisions. -/

namespace ZiminF38.Bridge

open Pilot Local

def pack : List Run → Nat
  | [] => 0
  | (x,b) :: rs => x.val + (if b then 8 else 0) + (pack rs <<< 4)

/-- Apply a table of eight 4-bit entries as the list is packed. -/
def packWith (table : Nat) : List Run → Nat
  | [] => 0
  | (x,b) :: rs =>
    (table >>> (4 * x.val)) % 16 + (if b then 8 else 0) + (packWith table rs <<< 4)

def fastPackNormalized : List Run → Nat
  | a :: b :: w =>
    packWith (Packed.inverse a.1.val b.1.val) (a :: b :: w)
  | k => pack k

def address (k : List Run) : Nat :=
  Packed.slot (k.length - 1) (fastPackNormalized k)

theorem packWith_eq {x y : L} (d : x ≠ y) (k : List Run) :
    packWith (Packed.inverse x.val y.val) k =
      pack (Group.act (Group.normal x y) k) := by
  induction k with
  | nil => rfl
  | cons r k ih =>
    obtain ⟨z,b⟩ := r
    rw [packWith, Packed.inverse_agrees x y z d, ih]
    rfl

theorem fastPackNormalized_eq {a b : Run} (d : a.1 ≠ b.1) (w : List Run) :
    fastPackNormalized (a :: b :: w) = pack (Group.norm (a :: b :: w)) :=
  packWith_eq d _

theorem address_norm {k : List Run} (hk : ∃ a b w, k = a :: b :: w ∧ a.1 ≠ b.1) :
    address k = Packed.slot ((Group.norm k).length - 1) (pack (Group.norm k)) := by
  obtain ⟨a,b,w,rfl,d⟩ := hk
  unfold address
  rw [fastPackNormalized_eq d]
  simp [Group.norm, Group.act]

theorem address_eq {k l : List Run}
    (hk : ∃ a b w, k = a :: b :: w ∧ a.1 ≠ b.1)
    (hl : ∃ a b w, l = a :: b :: w ∧ a.1 ≠ b.1)
    (e : Group.norm k = Group.norm l) : address k = address l := by
  rw [address_norm hk, address_norm hl, e]

end ZiminF38.Bridge
