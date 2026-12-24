import ZiminF38.Packet
import ZiminF38.Transport
import ZiminF38.Expansion
import ZiminF38.Tail

/-! No assumption that the generator is injective or even correct. Equality
of labels forces equality of the tested addresses. A hash collision could
reject a witness, never validate a gap. -/

namespace ZiminF38.Bridge

open Pilot Local

abbrev Entry := Nat × Group.G
abbrev source := input src
abbrev appendage := input add
abbrev expand := copies base

theorem single {v : Nat} (h : guardRow v = true) :
    (∀ a ∈ expand v, Route.Valid source appendage a ∧ Route.Tight source appendage a) ∧
    (expand v).Pairwise (Route.Apart source appendage) := by
  refine ⟨?_, copies_apart src add base (row_orbit h)⟩
  rintro ⟨x,g⟩ m
  have E : x = v := (copies_mem m).1
  subst x
  exact ⟨copy_valid src add (row_valid h).1 g, copy_tight src add (row_tight h) g⟩

theorem across {x y : Nat} (hx : guardRow x = true) (hy : guardRow y = true)
    (diff : Packed.Separated (Packed.readRow x) (Packed.readRow y)) :
    ∀ a ∈ expand x, ∀ b ∈ expand y, Route.Apart source appendage a b := by
  rintro ⟨u,g⟩ ma ⟨v,f⟩ mb k i j m n
  obtain ⟨(ex : u = x), (eg : base x = false → g = 0)⟩ := copies_mem ma
  obtain ⟨(ey : v = y), (ef : base y = false → f = 0)⟩ := copies_mem mb
  subst u v
  obtain ⟨p,hp,ep⟩ := Group.act_scan_mem.mp m
  obtain ⟨q,hq,eq⟩ := Group.act_scan_mem.mp n
  have H := ep.trans eq.symm
  have ne := Group.scan_orbit_eq hp hq (congrArg spell H)
  have he := address_eq (Group.scan_pair hp) (Group.scan_pair hq) ne
  obtain ⟨xp,xr⟩ := row_bit hx hp
  obtain ⟨yp,yr⟩ := row_bit hy hq
  cases bx : base x <;> cases by' : base y
  · have hh : Group.act g p = Group.act f q := H
    rw [eg bx, ef by', Group.act_id, Group.act_id] at hh
    subst q
    exact diff.raw_raw (xr bx).1 (yr by').1
  · exact diff.images_main (xr bx).2 (he.symm ▸ yp by')
  · exact diff.main_images (xp bx) (he.symm ▸ (yr by').2)
  · exact diff.main_main (xp bx) (he.symm ▸ yp by')

theorem Certified.expanded {qs : List Nat} {inv : Packed.Inventory} (h : Certified qs inv) :
    (∀ a ∈ qs.flatMap expand, Route.Valid source appendage a) ∧
    (∀ a ∈ qs.flatMap expand, Route.Tight source appendage a) ∧
    (qs.flatMap expand).Pairwise (Route.Apart source appendage) := by
  apply Route.expand_valid expand source appendage (fun v m => single (h.guarded v m))
  exact h.summary.2.imp_of_mem fun ha hb d => across (h.guarded _ ha) (h.guarded _ hb) d

def cost (v : Nat) := (if base v then 56 else 1) * width (add v)
def total (qs : List Nat) := (qs.map cost).sum

theorem total_eq (qs : List Nat) :
    width ((qs.flatMap expand).flatMap appendage) = total qs := by
  have he : ∀ q a, a ∈ expand q → width (appendage a) = width (add q) := by
    intro q a m
    unfold appendage input
    rw [Group.act_width, (copies_mem m).1]
  change Route.weight appendage (qs.flatMap expand) = _
  rw [Route.weight_expand expand appendage (fun q => width (add q)) qs he]
  simp only [expand, copies_count, total]
  rfl

/-- Sufficiency, for any accepted collection and any order realizing its
expanded multiset. The terminal 16 letters are already part of the body. -/
theorem witness_of_route {qs : List Nat} {inv : Packed.Inventory} (h : Certified qs inv)
    {route : List Entry} (hp : Route.Path source appendage Tail.opening route Tail.opening)
    (perm : route.Perm (qs.flatMap expand)) :
    ∃ w : List Letter, w.length = total qs + 160 ∧ Free 3 w := by
  obtain ⟨hv,ht,ha⟩ := h.expanded
  have valid : ∀ a ∈ route, Route.Valid source appendage a :=
    fun a m => hv a (perm.mem_iff.mp m)
  have ho := (Route.scan_path source appendage hp valid Tail.opening_window).1
  have he := Route.suffix_path source appendage hp valid Tail.opening_window
  have hf := Route.free_perm_path source appendage hp Tail.opening_window perm.symm hv ht ha
  refine ⟨_, ?_, Tail.append_free ho he hf⟩
  rw [List.length_append, Tail.extension_length, emit_append, List.length_append, Tail.opening_length]
  have hw := (Route.width_perm appendage perm).trans (total_eq qs)
  unfold width at hw
  omega

end ZiminF38.Bridge
