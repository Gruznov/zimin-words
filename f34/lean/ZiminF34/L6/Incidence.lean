import ZiminF34.L5.Certified
import Mathlib.Data.Finset.Powerset
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma

namespace ZiminF34.L6
open L3 L5

abbrev Vertex := List Letter
abbrev Edge := List Letter × Fin 2

def hosts (i : Edge) := possibleHosts i.1 i.2
def allEdges : Finset Edge := orders ×ˢ Finset.univ

def vertices : Bool → Finset Vertex
  | false => {[0,1,3], [0,2,1], [0,3,2], [1,2,3]}
  | true  => {[0,1,2], [0,2,3], [0,3,1], [1,3,2]}

/-- The rows use the actual oriented order and opposite-pair index as their key. -/
def rows : Bool → List (Edge × Vertex × Vertex)
  | false => [
      (([0,2,1,3],1), [0,1,3], [0,2,1]),
      (([0,1,3,2],1), [0,1,3], [0,3,2]),
      (([0,1,2,3],0), [0,1,3], [1,2,3]),
      (([0,3,2,1],1), [0,2,1], [0,3,2]),
      (([0,2,3,1],0), [0,2,1], [1,2,3]),
      (([0,3,1,2],0), [0,3,2], [1,2,3])]
  | true => [
      (([0,1,2,3],1), [0,1,2], [0,2,3]),
      (([0,3,1,2],1), [0,1,2], [0,3,1]),
      (([0,1,3,2],0), [0,1,2], [1,3,2]),
      (([0,2,3,1],1), [0,2,3], [0,3,1]),
      (([0,2,1,3],0), [0,2,3], [1,3,2]),
      (([0,3,2,1],0), [0,3,1], [1,3,2])]

def edges (b : Bool) : Finset Edge := ((rows b).map Prod.fst).toFinset

/-- Edges touching at least one member of a set of vertices. -/
def touching (b : Bool) (S : Finset Vertex) :=
  (edges b).filter (fun i => (S ∩ hosts i).Nonempty)

set_option maxRecDepth 100000
set_option maxHeartbeats 10000000

theorem host_table : ∀ b : Bool, ∀ row ∈ rows b,
    hosts row.1 = {row.2.1, row.2.2} := by decide +kernel

theorem edge_cover : edges false ∪ edges true = allEdges := by decide +kernel
theorem vertex_cover : vertices false ∪ vertices true = triples := by decide +kernel

theorem components_disjoint :
    Disjoint (edges false) (edges true) ∧ Disjoint (vertices false) (vertices true) := by
  decide +kernel

theorem complete_components : ∀ b : Bool,
    (vertices b).card = 4 ∧ (edges b).card = 6 ∧
    (edges b).image hosts = (vertices b).powersetCard 2 ∧
    (∀ v ∈ vertices b, ((edges b).filter (fun i => v ∈ hosts i)).card = 3) := by
  decide +kernel

theorem edge_unique : ∀ i ∈ allEdges, ∀ j ∈ allEdges, hosts i = hosts j → i = j := by
  rw [← edge_cover]
  decide +kernel

def graph : Finset (Finset Vertex) :=
  (vertices false).powersetCard 2 ∪ (vertices true).powersetCard 2

theorem graph_image : allEdges.image hosts = graph := by
  unfold graph
  rw [← edge_cover,Finset.image_union,(complete_components false).2.2.1,
      (complete_components true).2.2.1]

theorem unique_preimage {X : Finset Vertex} (hX : X ∈ graph) :
    ∃! i : Edge, i ∈ allEdges ∧ hosts i = X := by
  rw [← graph_image] at hX
  obtain ⟨i,hi,eq⟩ := Finset.mem_image.mp hX
  exact ⟨i,⟨hi,eq⟩,fun j h => edge_unique j h.1 i hi (h.2.trans eq.symm)⟩

theorem hosts_inside {b : Bool} {i : Edge} (hi : i ∈ edges b) :
    hosts i ⊆ vertices b ∧ (hosts i).card = 2 := by
  have h := Finset.mem_image_of_mem hosts hi
  rw [(complete_components b).2.2.1] at h
  exact Finset.mem_powersetCard.mp h

theorem edge_legal {b : Bool} {i : Edge} (hi : i ∈ edges b) : i ∈ allEdges := by
  rw [← edge_cover]
  cases b with
  | false => exact Finset.mem_union_left _ hi
  | true => exact Finset.mem_union_right _ hi

theorem vertex_legal {b : Bool} {v : Vertex} (hv : v ∈ vertices b) : v ∈ triples := by
  rw [← vertex_cover]
  cases b with
  | false => exact Finset.mem_union_left _ hv
  | true => exact Finset.mem_union_right _ hv

/-- The five possible sizes of S give 0,3,5,6,6 touching edges. Only subsets
of four vertices are inspected. Counts of physical ends are unrestricted. -/
theorem touching_budget : ∀ b : Bool, ∀ S ∈ (vertices b).powerset,
    2 * ((touching b S).card : Int) ≤ 2 + 4 * (S.card : Int) := by
  decide +kernel

end ZiminF34.L6
