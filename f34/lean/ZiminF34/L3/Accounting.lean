import ZiminF34.L3.Finite
import ZiminF34.L3.Geometry
import ZiminF34.L3.Telescope

namespace ZiminF34.L3
open L2

def actual (w : List Letter) := (scan w).toFinset
def row (w : List Letter) (r : Nat) := (actual w).filter fun a => a.internal.length = r
def chains (w : List Letter) (r : Nat) := (row w r).image Charge.chain
def members (w : List Letter) (k : ChainId) := (actual w).filter (·.chain = k)
def used (w : List Letter) (k : ChainId) := (members w k).image key
def chainPay (w : List Letter) (k : ChainId) := ∑ a ∈ members w k, pay a
def rowPay (w : List Letter) (r : Nat) := ∑ a ∈ row w r, pay a
def fiber (s : Finset Charge) (m : Mark) := s.filter (key · = m)
def count (w : List Letter) (m : Mark) : Nat := (fiber (actual w) m).card

@[simp] theorem mem_actual {w a} : a ∈ actual w ↔ a ∈ scan w := List.mem_toFinset
@[simp] theorem mem_members {w k a} : a ∈ members w k ↔ a ∈ scan w ∧ a.chain = k := by
  simp [members]
@[simp] theorem mem_row {w r a} : a ∈ row w r ↔ a ∈ scan w ∧ a.internal.length = r := by
  simp [row]

theorem chain_data {w k r} (hk : k ∈ chains w r) :
    k.rank = r ∧ (members w k).Nonempty := by
  obtain ⟨a,ha,rfl⟩ := Finset.mem_image.mp hk
  obtain ⟨ha,hr⟩ := mem_row.mp ha
  obtain ⟨x⟩ := scan_origin ha
  exact ⟨(chain_fields x).2.trans hr, a,mem_members.mpr ⟨ha,rfl⟩⟩

theorem member_rank {w k a} (ha : a ∈ members w k) : a.internal.length = k.rank := by
  obtain ⟨hscan,rfl⟩ := mem_members.mp ha
  obtain ⟨x⟩ := scan_origin hscan
  exact (chain_fields x).2.symm

theorem member_at {w k r} (hk : k ∈ chains w r) {i : Nat} (hl : k.first ≤ i)
    (hu : i ≤ k.last) : ∃ a ∈ members w k, a.runId = i := by
  obtain ⟨a,ha⟩ := (chain_data hk).2
  obtain ⟨hscan,rfl⟩ := mem_members.mp ha
  obtain ⟨b,hb,hc,hi⟩ := chain_at hscan hl hu
  exact ⟨b,mem_members.mpr ⟨hb,hc⟩,hi⟩

theorem entry_exists {w k r} (hk : k ∈ chains w r) :
    ∃ a ∈ members w k, a.runId = k.first := by
  obtain ⟨a,ha⟩ := (chain_data hk).2
  obtain ⟨ha,e⟩ := mem_members.mp ha
  obtain ⟨x⟩ := scan_origin ha
  exact member_at hk (by rfl) (e ▸ le_trans x.maximal_chain.left x.maximal_chain.right)

theorem used_legal {w k r} (hk : k ∈ chains w r) {m} (hm : m ∈ used w k) : m ∈ marks r := by
  obtain ⟨a,ha,rfl⟩ := Finset.mem_image.mp hm
  simpa only [member_rank ha,(chain_data hk).1] using key_mem (mem_members.mp ha).1

theorem used_unique {w : List Letter} (hw : Free 3 w) {k l m}
    (hk : m ∈ used w k) (hl : m ∈ used w l) : k = l := by
  obtain ⟨a,ha,h₁⟩ := Finset.mem_image.mp hk
  obtain ⟨b,hb,h₂⟩ := Finset.mem_image.mp hl
  obtain ⟨hscan,rfl⟩ := mem_members.mp ha
  obtain ⟨hscanB,rfl⟩ := mem_members.mp hb
  rcases key_repeat hw hscan hscanB (h₁.trans h₂.symm) with rfl | h
  · rfl
  · exact h.1

theorem fiber_bound {w : List Letter} (hw : Free 3 w) {s : Finset Charge} (hs : s ⊆ actual w)
    (m : Mark) : (fiber s m).card ≤ 2 := by
  let f := (scan w).filter fun a => a.label == m.spell
  have sub : fiber s m ⊆ f.toFinset := by
    intro a ha
    obtain ⟨ha,hm⟩ := Finset.mem_filter.mp ha
    have H := mem_actual.mp (hs ha)
    apply List.mem_toFinset.mpr
    exact List.mem_filter.mpr ⟨H, beq_iff_eq.mpr ((spell_key H).symm.trans (congrArg Mark.spell hm))⟩
  exact (Finset.card_le_card sub).trans ((List.toFinset_card_le f).trans (charges_of_label_le_two hw _))

theorem group_const (s : Finset Charge) (f : Mark → Int) :
    (∑ a ∈ s, f (key a)) = ∑ m ∈ s.image key, ((fiber s m).card : Int) * f m := by
  have h := Finset.sum_fiberwise_of_maps_to (s := s) (t := s.image key)
    (g := key) (fun a ha => Finset.mem_image_of_mem _ ha) (fun a => f (key a))
  rw [← h]
  apply Finset.sum_congr rfl
  intro m hm
  calc
    _ = ∑ _a ∈ fiber s m, f m := Finset.sum_congr rfl fun a ha =>
      congrArg f (Finset.mem_filter.mp ha).2
    _ = _ := by simp

theorem sum_chains {w r} : (∑ k ∈ chains w r, chainPay w k) = rowPay w r := by
  have h := Finset.sum_fiberwise_of_maps_to (s := row w r) (t := chains w r) (g := Charge.chain)
    (fun _ ha => Finset.mem_image_of_mem _ ha) pay
  unfold rowPay
  rw [← h]
  apply Finset.sum_congr rfl
  intro k hk
  unfold chainPay
  congr 1
  ext a
  simp only [mem_members,Finset.mem_filter,mem_row]
  constructor
  · intro hm
    exact ⟨⟨hm.1,(member_rank (mem_members.mpr hm)).trans (chain_data hk).1⟩,hm.2⟩
  · exact fun h => ⟨h.1.1,h.2⟩

end ZiminF34.L3
