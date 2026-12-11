import ZiminF35.L5.Stream

namespace ZiminF35.L5
open L3 L4

theorem mark_legal {w k} (hk : k ∈ chains w 3) {m} (hm : m ∈ marksIn w k) : m ∈ marks 3 := used_legal hk (by rwa [← marks_set hk,List.mem_toFinset])

theorem mark_order {w τ k} (hk : k ∈ orderChains w τ) {m} (hm : m ∈ used w k) : m.order=τ := by
  obtain ⟨a,ha,rfl⟩ := Finset.mem_image.mp hm
  exact (Finset.mem_filter.mp ((order_chain_data hk).2 a ha)).2

theorem opposite_order {w τ k} (hk : k ∈ orderChains w τ) : opposite w k ∈ orderChains w.reverse (revOrder τ) := by
  have K := (order_chain_data hk).1
  obtain ⟨a,ha⟩ := (chain_data K).2
  obtain ⟨b,hb,_,ke⟩ := opposite_member K ha
  have usedA : key a ∈ used w k := Finset.mem_image_of_mem _ ha
  have r := (member_rank hb).trans (chain_data (opposite_chain K)).1
  exact Finset.mem_image.mpr ⟨b,Finset.mem_filter.mpr ⟨mem_row.mpr ⟨(mem_members.mp hb).1,r⟩,
    by rw [ke,(mark_reflection (used_legal K usedA)).1,mark_order hk usedA]⟩,(mem_members.mp hb).2⟩

theorem reverse_used {w k} (hk : k ∈ chains w 3) : used w.reverse (opposite w k) = (used w k).image reflectMark := by
  rw [← marks_set (opposite_chain hk),marks_opposite hk,← marks_set hk]; ext; simp

theorem sum_nodup {α} [DecidableEq α] (xs : List α) (h : xs.Nodup) (f : α → Int) : (xs.map f).sum = ∑ a ∈ xs.toFinset, f a := by
  induction xs with
  | nil => simp
  | cons a xs ih => obtain ⟨out,nd⟩ := List.nodup_cons.mp h; simp [out,ih nd]

def middleTotal (ms : List Mark) := (ms.map (fun m => width m 1)).sum
def firstWidth (ms : List Mark) := (ms.head?.map (width · 0)).getD 0

theorem entry_upper {w k} (hk : k ∈ chains w 3) : chainPay w k ≤ firstWidth (marksIn w k)+middleTotal (marksIn w k) := by
  have H := chain_bounds hk
  have pos : 0 < countSteps k := by unfold countSteps; omega
  have A := read_at hk pos
  have G := pay_split hk A.1 (by simpa using A.2)
  have P := entry_bound hk A.1
  have group := group_const (members w k) (fun m => width m 1)
  have middle : middleTotal (marksIn w k) = ∑ a ∈ members w k, width (key a) 1 := by
    unfold middleTotal marksIn
    rw [List.map_map,sum_nodup _ (charges_nodup hk),charges_set hk]; rfl
  have head : firstWidth (marksIn w k) = width (key (read w k 0)) 0 := by
    unfold firstWidth
    rw [List.head?_eq_getElem?,List.getElem?_eq_getElem (by simpa using pos),mark_at]; rfl
  change (∑ a ∈ members w k, width (key a) 1) = ∑ m ∈ used w k, multiplicity w k m * width m 1 at group
  simp [alpha,bonus] at G P; rw [head,middle,group]; omega

private theorem cast_mapped_sum (xs : List Mark) (f : Mark → Nat) (g : Mark → Int)
    (eq : ∀ m ∈ xs, (f m : Int) = g m) : ((xs.map f).sum : Int) = (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [eq x List.mem_cons_self,ih (fun m hm => eq m (List.mem_cons_of_mem _ hm))]

theorem model_middles {w k} (hk : k ∈ chains w 3) : (L2.midSum (physical w k).labels : Int)=middleTotal (marksIn w k) := by
  rw [physical_labels hk]; unfold L2.midSum middleTotal
  rw [List.map_map]; exact cast_mapped_sum _ _ _ (fun m hm => (price_code (mark_legal hk hm)).2.2.1)

theorem middle_reverse {w k} (hk : k ∈ chains w 3) : middleTotal (marksIn w.reverse (opposite w k))=middleTotal (marksIn w k) := by
  rw [marks_opposite hk]; unfold middleTotal
  rw [List.map_map,List.map_reverse,List.sum_reverse]; congr 1
  apply List.map_congr_left; intro m hm; exact (mark_reflection (mark_legal hk hm)).2.2.2.1

theorem model_entries {w k} (hk : k ∈ chains w 3) :
    (L2.lengthOf (physical w k).first : Int)=firstWidth (marksIn w k) ∧
    (L2.lengthOf ((physical w k).rest.getLastD (physical w k).second) : Int)=firstWidth (marksIn w.reverse (opposite w k)) := by
  have B := chain_bounds hk
  have nonempty : marksIn w k ≠ [] := by intro e; have h := marksIn_length w k; rw [e] at h; simp [countSteps] at h; omega
  have head := List.head?_eq_head nonempty
  have last := List.getLast?_eq_getLast nonempty
  have F := price_code (mark_legal hk (List.head_mem nonempty))
  have R := price_code (mark_legal hk (List.getLast_mem nonempty))
  have T := mark_reflection (mark_legal hk (List.getLast_mem nonempty))
  rw [marks_opposite hk]
  simpa [firstWidth,physical,model,head,last,T.2.2.1] using And.intro F.1 R.2.1

end ZiminF35.L5
