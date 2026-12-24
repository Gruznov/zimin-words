import ZiminF38.L6.Table

/-! # L6 · seven incident edges and all choices of endpoint triple -/
namespace ZiminF38.L6
set_option maxHeartbeats 10000000
set_option maxRecDepth 8192

def vertex (v j : Nat) : Int :=
  if j = 0 then 1 + (↑(v / 64) : Int) else decode (v % 64) (j-1)

theorem vertex_complete {u : Nat → Int} (hu : Valid 7 u) :
    ∃ v : Fin 128, ∀ j, j < 7 → vertex v.val j = u j := by
  let e := fun i : Nat => u (i+1)
  have he : Valid 6 e := fun i hi => hu (i+1) (by omega)
  let v := (u 0 - 1).toNat * 64 + code e
  have b := hu 0 (by decide)
  have c := code_lt he
  have top : 1 + (↑(v / 64) : Int) = u 0 := by unfold v; omega
  have low : v % 64 = code e := by unfold v; omega
  refine ⟨⟨v, by unfold v; omega⟩, ?_⟩
  intro j hj
  change vertex v j = _
  cases j with
  | zero => exact top
  | succ j =>
    simp only [vertex, Nat.succ_ne_zero, if_false, Nat.add_sub_cancel, low]
    exact decode_code he j (by omega)

/-- Omit j. Read the next six entries in their actual direction. -/
def projection (u : Nat → Int) (j i : Nat) : Int := u ((j+i+1) % 7)
def edge (u : Nat → Int) (j : Nat) : Int := G (code (projection u j))
def incident (u : Nat → Int) : Int :=
  edge u 0 + edge u 1 + edge u 2 + edge u 3 + edge u 4 + edge u 5 + edge u 6
def triple (u : Nat → Int) (i : Nat) : Int :=
  u (i%7) + u ((i+1)%7) + u ((i+2)%7)

theorem cover_check : ∀ v : Fin 128, ∀ i : Fin 7,
    14 * triple (vertex v.val) i.val ≤ incident (vertex v.val) := by
  decide +kernel

theorem cover {u : Nat → Int} (hu : Valid 7 u) (i : Nat) (hi : i < 7) :
    14 * triple u i ≤ incident u := by
  obtain ⟨v, hv⟩ := vertex_complete hu
  have equal (j : Nat) : edge (vertex v.val) j = edge u j :=
    congrArg G (code_congr fun t _ => hv _ (Nat.mod_lt _ (by decide)))
  have h : 14 * triple (vertex v.val) i ≤ incident (vertex v.val) :=
    cover_check v ⟨i,hi⟩
  simp only [incident, equal, triple, hv _ (Nat.mod_lt _ (by decide : 0 < 7))] at h
  exact h

end ZiminF38.L6
