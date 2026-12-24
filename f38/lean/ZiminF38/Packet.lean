import ZiminF38.Guard

/-!
Glue a page checked by both the packed verifier and the reference scanner
into a certificate. Joining certificates requires only a check on inventories.
-/
namespace ZiminF38.Bridge
open Pilot Local

structure Certified (xs : List Nat) (inv : Packed.Inventory) : Prop where
  clean : Packed.clean inv = true
  summary : Packed.Summary xs inv
  guarded : ∀ x ∈ xs, guardRow x = true

theorem certify_page {n v : Nat} {inv : Packed.Inventory}
    (hp : Packed.check (Packed.page n v) inv = true) (hg : guardPage n v = true) :
    Certified (Packed.rows n v) inv := by
  obtain ⟨rfl, h⟩ := Packed.check_iff.mp hp
  exact ⟨h, Packed.page_summary h, List.all_eq_true.mp hg⟩

theorem certify_combine {xs : List (List Nat × Packed.Inventory)} {inv : Packed.Inventory}
    (hs : ∀ z ∈ xs, Certified z.1 z.2)
    (hc : Packed.check (Packed.combine (xs.map Prod.snd)) inv = true) :
    Certified (xs.flatMap Prod.fst) inv := by
  obtain ⟨rfl, h⟩ := Packed.check_iff.mp hc
  refine ⟨h, Packed.combine_summary h (fun z hz => (hs z hz).summary), ?_⟩
  intro x hx
  obtain ⟨z, hz, hxz⟩ := List.mem_flatMap.mp hx
  exact (hs z hz).guarded x hxz

theorem certify_join {xs ys : List Nat} {a b inv : Packed.Inventory}
    (ha : Certified xs a) (hb : Certified ys b)
    (hc : Packed.check (Packed.join a b) inv = true) :
    Certified (xs ++ ys) inv := by
  obtain ⟨rfl, h⟩ := Packed.check_iff.mp hc
  refine ⟨h, Packed.join_summary h ha.summary hb.summary, ?_⟩
  intro x hx
  exact (List.mem_append.mp hx).elim (ha.guarded x) (hb.guarded x)

theorem certify_nil : Certified [] ⟨0,0,0⟩ :=
  ⟨by decide +kernel, by simp [Packed.Summary], by simp⟩

end ZiminF38.Bridge
