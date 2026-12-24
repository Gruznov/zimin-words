import ZiminF38.Sound
import ZiminF38.Lift
import ZiminF38.Semantics

/-! The finite input still to be supplied is a certified collection of
representatives, its window schedule, and its total weight. No premises about
absence of patterns or about the scan of the expanded word are required. -/

namespace ZiminF38
open Pilot Local Bridge

structure Schedule (main : List Nat) (extras : List (List Nat)) : Prop where
  primary : ∀ a ∈ main, base a = true
  secondary : ∀ a ∈ extras.flatten, base a = false
  path : ∃ w, Route.Path src add w main (Group.act 6 w)
  overlaps : ∀ z : Group.G, z = 43 ∨ z = 23 →
    ∃ a ∈ main, ∃ b ∈ main, src a = Group.act z (src b)
  closed : ∀ ys ∈ extras, ∃ u, Route.Path src add u ys u
  attached : ∀ ys ∈ extras, ∃ a ∈ main, ∃ g : Group.G, ∃ b ∈ ys,
    Group.act g (src a) = src b
  cut : ∃ x ∈ main, src x = Tail.opening

theorem schedule_sound {main : List Nat} {extras : List (List Nat)}
    {inv : Packed.Inventory} (h : Certified (main ++ extras.flatten) inv)
    (s : Schedule main extras) :
    ∃ w : List Letter, w.length = total (main ++ extras.flatten) + 160 ∧ Free 3 w := by
  obtain ⟨_,hw⟩ := s.path
  obtain ⟨x,hx,he⟩ := s.cut
  obtain ⟨q,hq,p⟩ := lift_assemble src add base s.primary s.secondary hw s.overlaps
    s.closed s.attached hx
  rw [he] at hq
  exact witness_of_route h hq p

/-- Conditional only. Instantiating these three premises on the full
collection is the data stage, outside L1. -/
theorem lower_of_certificate {main : List Nat} {extras : List (List Nat)}
    {inv : Packed.Inventory} (h : Certified (main ++ extras.flatten) inv)
    (s : Schedule main extras) (len : total (main ++ extras.flatten) = 27595496) :
    ∃ w : List (Fin 8), w.length = 27595656 ∧ Free 3 w := by
  obtain ⟨w,hw,hf⟩ := schedule_sound h s
  rw [len] at hw
  exact ⟨w,hw,hf⟩

end ZiminF38
