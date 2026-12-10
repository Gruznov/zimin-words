import ZiminF34.L6.Incidence

namespace ZiminF34.L6

/-- Count a pair's ends before clipping the credit. -/
def clip (n : Nat) : Int := (min 2 n : Nat)

theorem clip_le_two (n : Nat) : clip n ≤ 2 := by
  unfold clip
  exact_mod_cast min_le_left 2 n

theorem clip_le_count (n : Nat) : clip n ≤ n := by
  unfold clip
  exact_mod_cast min_le_right 2 n

theorem clip_removal (h e : Nat) :
    0 ≤ clip (h+e) - clip h ∧ clip (h+e) - clip h ≤ (e : Int) := by
  unfold clip
  omega

/-- Four arbitrary integer losses and nonnegative incident counts. The
cardinality estimate on edges that meet a heavy vertex is the only graph input. -/
theorem component_bound (b : Bool) (loss : Vertex → Int) (c : Edge → Vertex → Nat)
    (nn : ∀ v ∈ vertices b, 0 ≤ loss v)
    (support : ∀ i ∈ edges b, ∀ v ∈ vertices b, v ∉ hosts i → c i v = 0)
    (zero : ∀ v ∈ vertices b, loss v = 0 → ∑ i ∈ edges b, c i v = 0)
    (one : ∀ v ∈ vertices b, loss v = 1 → ∑ i ∈ edges b, c i v ≤ 2) :
    (∑ i ∈ edges b, clip (∑ v ∈ vertices b, c i v)) ≤
      2 + 2 * ∑ v ∈ vertices b, loss v := by
  classical
  let heavy := (vertices b).filter (fun v => 2 ≤ loss v)
  let small := vertices b \ heavy
  have sub : heavy ⊆ vertices b := Finset.filter_subset _ _
  have split : heavy ∪ small = vertices b := by
    ext v
    simp only [small,Finset.mem_union,Finset.mem_sdiff]
    constructor
    · rintro (h|h)
      · exact sub h
      · exact h.1
    · intro h
      by_cases hh : v ∈ heavy
      · exact Or.inl hh
      · exact Or.inr ⟨h,hh⟩
  have disj : Disjoint heavy small :=
    Finset.disjoint_left.mpr fun _ hh hs => (Finset.mem_sdiff.mp hs).2 hh
  have edgeBound (i : Edge) (hi : i ∈ edges b) :
      clip (∑ v ∈ vertices b, c i v) ≤
        (if (heavy ∩ hosts i).Nonempty then (2:Int) else 0) +
        ∑ v ∈ small, (c i v : Int) := by
    by_cases hit : (heavy ∩ hosts i).Nonempty
    · rw [if_pos hit]
      have nonneg : 0 ≤ ∑ v ∈ small, (c i v : Int) :=
        Finset.sum_nonneg fun _ _ => Int.natCast_nonneg _
      have bound := clip_le_two (∑ v ∈ vertices b, c i v)
      omega
    · rw [if_neg hit,zero_add]
      have restrict : (∑ v ∈ small, c i v) = ∑ v ∈ vertices b, c i v := by
        apply Finset.sum_subset (fun _ h => (Finset.mem_sdiff.mp h).1)
        intro v hv outside
        apply support i hi v hv
        intro inc
        have big : v ∈ heavy := by
          by_contra h
          exact outside (Finset.mem_sdiff.mpr ⟨hv,h⟩)
        exact hit ⟨v,Finset.mem_inter.mpr ⟨big,inc⟩⟩
      rw [← Nat.cast_sum,restrict]
      exact clip_le_count _
  have smallBound (v : Vertex) (hs : v ∈ small) :
      (∑ i ∈ edges b, (c i v : Int)) ≤ 2 * loss v := by
    obtain ⟨hv,notBig⟩ := Finset.mem_sdiff.mp hs
    have lt : loss v < 2 := by
      by_contra! h
      exact notBig (Finset.mem_filter.mpr ⟨hv,h⟩)
    have nonneg := nn v hv
    rw [← Nat.cast_sum]
    rcases (show loss v = 0 ∨ loss v = 1 by omega) with z|u
    · rw [zero v hv z,z]; simp
    · have h := one v hv u
      rw [u]; omega
  have bigCost : 4 * (heavy.card : Int) ≤ ∑ v ∈ heavy, 2 * loss v := by
    have h := Finset.sum_le_sum (s := heavy) (f := fun _ => (4:Int))
      (g := fun v => 2 * loss v) (fun v hv => by
        have hheavy : 2 ≤ loss v := (Finset.mem_filter.mp hv).2
        change (4 : Int) ≤ 2 * loss v
        omega)
    simpa [nsmul_eq_mul,mul_comm] using h
  have countBudget := touching_budget b heavy (Finset.mem_powerset.mpr sub)
  have touches : (∑ i ∈ edges b, if (heavy ∩ hosts i).Nonempty then (2:Int) else 0) =
      2 * ((touching b heavy).card : Int) := by
    rw [← Finset.sum_filter]
    simp [touching,nsmul_eq_mul,mul_comm]
  have aggregate := Finset.sum_le_sum edgeBound
  rw [Finset.sum_add_distrib,touches,Finset.sum_comm (s := edges b) (t := small)] at aggregate
  have lightCost := Finset.sum_le_sum smallBound
  have lossSplit : (∑ v ∈ heavy, 2 * loss v) + (∑ v ∈ small, 2 * loss v) =
      2 * ∑ v ∈ vertices b, loss v := by
    rw [← Finset.sum_union disj,split,Finset.mul_sum]
  omega

end ZiminF34.L6
