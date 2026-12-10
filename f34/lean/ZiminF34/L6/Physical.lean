import ZiminF34.L6.Credits

namespace ZiminF34.L6
open L3 L5

def counted (w : List Letter) (i : Edge) (v : Vertex) := atHost w i.1 i.2 v

theorem host_support {w : List Letter} (hw : Free 3 w) (i : Edge) (v : Vertex)
    (out : v ∉ hosts i) : counted w i v = 0 := by
  change ((pairEnds w i.1 i.2).filter (fun a => receiver w a = some v)).card = 0
  by_contra hn
  obtain ⟨a,ha⟩ := Finset.card_pos.mp (Nat.pos_of_ne_zero hn)
  obtain ⟨pair,addr⟩ := Finset.mem_filter.mp ha
  cases eq : destination w a with
  | inl r => simp [receiver,eq] at addr
  | inr t =>
    have hv : chainOrder w t.1 = v := by simpa [receiver,eq] using addr
    exact out (hv ▸ host_on_pair hw pair eq)

theorem physical_row {w : List Letter} (hw : Free 3 w) {b : Bool} {i : Edge}
    (hi : i ∈ edges b) : (∑ v ∈ vertices b, counted w i v) = hCount w i.1 i.2 := by
  calc
    _ = ∑ v ∈ triples, counted w i v := by
      apply Finset.sum_subset (fun _ hv => vertex_legal hv)
      intro v _ out
      exact host_support hw i v (fun h => out ((hosts_inside hi).1 h))
    _ = _ := host_refinement w i.1 i.2

private theorem other_side {b : Bool} {v : Vertex} (h : v ∈ vertices b) :
    v ∉ vertices (!b) := by
  cases b with
  | false => exact fun hh => (Finset.disjoint_left.mp components_disjoint.2) h hh
  | true => exact fun hh => (Finset.disjoint_left.mp components_disjoint.2) hh h

set_option maxRecDepth 8192 in
theorem physical_column {w : List Letter} (hw : Free 3 w) {b : Bool} {v : Vertex}
    (hv : v ∈ vertices b) : (∑ i ∈ edges b, counted w i v) = H w v := by
  calc
    _ = ∑ i ∈ allEdges, counted w i v := by
      apply Finset.sum_subset (fun _ hi => edge_legal (b := b) hi)
      intro i hi out
      have elsewhere : i ∈ edges (!b) := by
        rw [← edge_cover] at hi
        cases b with
        | false => exact (Finset.mem_union.mp hi).resolve_left out
        | true => exact (Finset.mem_union.mp hi).resolve_right out
      exact host_support hw i v (fun h => other_side hv ((hosts_inside elsewhere).1 h))
    _ = _ := by
      rw [allEdges,Finset.sum_product]
      exact host_column w v

theorem attached_component (w : List Letter) (hw : Free 3 w) (b : Bool) :
    (∑ i ∈ edges b, clip (hCount w i.1 i.2)) ≤
      2 + 2 * ∑ v ∈ vertices b, tripleLoss w v := by
  have bound := component_bound b (tripleLoss w) (counted w)
    (fun _ hv => triple_loss_nonneg hw (vertex_legal hv))
    (fun i _ v _ h => host_support hw i v h)
    (fun v hv h => (physical_column hw hv).trans ((low_hosts hw (vertex_legal hv)).2.1 h))
    (fun v hv h => by rw [physical_column hw hv]; exact (low_hosts hw (vertex_legal hv)).2.2 (by omega))
  have eq := Finset.sum_congr (s₁ := edges b) (s₂ := edges b) rfl
    (f := fun i => clip (∑ v ∈ vertices b, counted w i v))
    (g := fun i => clip (hCount w i.1 i.2)) (fun _ hi => congrArg clip (physical_row hw hi))
  rwa [eq] at bound

theorem attached_total (w : List Letter) (hw : Free 3 w) :
    (∑ i ∈ allEdges, clip (hCount w i.1 i.2)) ≤ 4 + 2 * ∑ v ∈ triples, tripleLoss w v := by
  have left := attached_component w hw false
  have right := attached_component w hw true
  rw [← edge_cover,Finset.sum_union components_disjoint.1,
      ← vertex_cover,Finset.sum_union components_disjoint.2]
  omega

end ZiminF34.L6
