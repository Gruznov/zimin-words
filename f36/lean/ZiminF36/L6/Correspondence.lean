import ZiminF36.L6.Reading

/-!
# L6 · the bijections of returns, labels and chains

For `k ∈ chains w 4`, `mirrorCharge w k a` is the return of `opposite w k` at local index
`k.last − a.runId`, i.e. closing run `n + 4 − a.runId` of the corresponding piece. It is an actual
member of the opposite chain with the reflected label (`mirror_facts`), and the same construction in
`w.reverse` maps it back (`mirror_involutive`). Hence:

* `mirrorCharge w k` is a bijection of the returns (`mirror_bijOn`), and sums over the returns of the
  opposite chain are sums over the returns of `k` (`sum_opposite_members`);
* the returns are counted equally (`members_card_opposite`), in reverse order (`mirror_index`), the
  first forward return matching the last reverse one and conversely (`mirror_first`, `mirror_last`);
* the used labels of the opposite chain are the reflected used labels (`used_opposite`) and every
  reflected label has the same multiplicity (`multiplicity_opposite`);
* `opposite w` maps `chains w 4` injectively onto `chains w.reverse 4` (`opposite_injOn`,
  `chains_opposite`, `opposite_bijOn`), so sums over the reverse chains are sums over the forward
  chains (`sum_chains_opposite`).

The equivalence `chargeEquiv` of f35 (`ZiminF35/L5/Correspondence.lean`) is replaced by the explicit
map `mirrorCharge`, which is better suited to `Finset.sum_nbij'`; the chain bijection is new.
-/

namespace ZiminF36.L6
open L3 L4

/-- The return of the opposite chain matching a return `a` of `k`. -/
def mirrorCharge (w : List Letter) (k : ChainId) (a : Charge) : Charge :=
  read w.reverse (opposite w k) (k.last - a.runId)

theorem mirror_facts {w k} (hk : k ∈ chains w 4) {a} (ha : a ∈ members w k) :
    mirrorCharge w k a ∈ members w.reverse (opposite w k) ∧
      (mirrorCharge w k a).runId = runCount w k.pieceId + 4 - a.runId ∧
      key (mirrorCharge w k a) = reflectMark (key a) := by
  obtain ⟨b, hb, idx, keyb⟩ := opposite_member hk ha
  obtain ⟨B1, B2, B3⟩ := chain_bounds hk
  obtain ⟨h₁, L, -⟩ := member_index hk ha
  unfold countSteps at h₁
  have e : mirrorCharge w k a = b := by
    unfold mirrorCharge
    apply read_unique (opposite_chain hk) hb
    · rw [opposite_count hk]; unfold countSteps; omega
    · simp only [opposite]; omega
  rw [e]
  exact ⟨hb, idx, keyb⟩

/-- The correspondence of returns is an involution. -/
theorem mirror_involutive {w k} (hk : k ∈ chains w 4) {a} (ha : a ∈ members w k) :
    mirrorCharge w.reverse (opposite w k) (mirrorCharge w k a) = a := by
  obtain ⟨hb, idx, -⟩ := mirror_facts hk ha
  obtain ⟨hc, idx', -⟩ := mirror_facts (opposite_chain hk) hb
  rw [List.reverse_reverse, opposite_twice hk] at hc
  rw [opposite_runCount hk] at idx'
  obtain ⟨B1, B2, B3⟩ := chain_bounds hk
  obtain ⟨h₁, L, -⟩ := member_index hk ha
  unfold countSteps at h₁
  apply eq_at_index (mem_members.mp hc).1 (mem_members.mp ha).1
    ((mem_members.mp hc).2.trans (mem_members.mp ha).2.symm)
  omega

private theorem back_member {w k} (hk : k ∈ chains w 4) {b} (hb : b ∈ members w.reverse (opposite w k)) :
    mirrorCharge w.reverse (opposite w k) b ∈ members w k := by
  have h := (mirror_facts (opposite_chain hk) hb).1
  rwa [List.reverse_reverse, opposite_twice hk] at h

private theorem back_involutive {w k} (hk : k ∈ chains w 4) {b}
    (hb : b ∈ members w.reverse (opposite w k)) :
    mirrorCharge w k (mirrorCharge w.reverse (opposite w k) b) = b := by
  have h := mirror_involutive (opposite_chain hk) hb
  rwa [List.reverse_reverse, opposite_twice hk] at h

/-- The correspondence of returns is a bijection between the returns of `k` and of its opposite. -/
theorem mirror_bijOn {w k} (hk : k ∈ chains w 4) :
    Set.BijOn (mirrorCharge w k) (members w k) (members w.reverse (opposite w k)) := by
  refine ⟨fun a ha => (mirror_facts hk ha).1, ?_, ?_⟩
  · intro a ha b hb e
    have h := congrArg (mirrorCharge w.reverse (opposite w k)) e
    rwa [mirror_involutive hk ha, mirror_involutive hk hb] at h
  · intro b hb
    exact ⟨_, back_member hk hb, back_involutive hk hb⟩

/-- Transfer of a finite sum over the returns of the opposite chain. -/
theorem sum_opposite_members {w k} (hk : k ∈ chains w 4) (g : Charge → Int) :
    ∑ b ∈ members w.reverse (opposite w k), g b = ∑ a ∈ members w k, g (mirrorCharge w k a) := by
  symm
  exact Finset.sum_nbij' (mirrorCharge w k) (mirrorCharge w.reverse (opposite w k))
    (fun a ha => (mirror_facts hk ha).1) (fun b hb => back_member hk hb)
    (fun a ha => mirror_involutive hk ha) (fun b hb => back_involutive hk hb) (fun a _ => rfl)

/-- Both chains have the same number of returns. -/
theorem members_card_opposite {w k} (hk : k ∈ chains w 4) :
    (members w.reverse (opposite w k)).card = (members w k).card := by
  rw [member_count (opposite_chain hk), member_count hk, opposite_count hk]

/-- Local indices of corresponding returns satisfy `i + j + 1 = countSteps k`. -/
theorem mirror_index {w k} (hk : k ∈ chains w 4) {i j} (ij : i + j + 1 = countSteps k) :
    mirrorCharge w k (read w k i) = read w.reverse (opposite w k) j := by
  have A := read_at hk (i := i) (by omega)
  unfold mirrorCharge
  rw [A.2]
  congr 1
  unfold countSteps at ij
  omega

/-- The first forward return corresponds to the last reverse return. -/
theorem mirror_first {w k} (hk : k ∈ chains w 4) :
    mirrorCharge w k (read w k 0) = read w.reverse (opposite w k) (countSteps (opposite w k) - 1) := by
  obtain ⟨B1, B2, B3⟩ := chain_bounds hk
  apply mirror_index hk
  rw [opposite_count hk]; unfold countSteps; omega

/-- The last forward return corresponds to the first reverse return. -/
theorem mirror_last {w k} (hk : k ∈ chains w 4) :
    mirrorCharge w k (read w k (countSteps k - 1)) = read w.reverse (opposite w k) 0 := by
  obtain ⟨B1, B2, B3⟩ := chain_bounds hk
  apply mirror_index hk
  unfold countSteps; omega

/-- The labels used by the opposite chain are the reflected labels. -/
theorem used_opposite {w k} (hk : k ∈ chains w 4) :
    used w.reverse (opposite w k) = (used w k).image reflectMark := by
  ext m
  simp only [used, Finset.mem_image]
  constructor
  · rintro ⟨b, hb, rfl⟩
    have h3 := (mirror_facts (opposite_chain hk) hb).2.2
    refine ⟨key (mirrorCharge w.reverse (opposite w k) b), ⟨_, back_member hk hb, rfl⟩, ?_⟩
    rw [h3, reflectMark_twice]
  · rintro ⟨n, ⟨a, ha, rfl⟩, rfl⟩
    obtain ⟨h1, -, h3⟩ := mirror_facts hk ha
    exact ⟨_, h1, h3⟩

theorem used_card_opposite {w k} (hk : k ∈ chains w 4) :
    (used w.reverse (opposite w k)).card = (used w k).card := by
  rw [used_opposite hk, Finset.card_image_of_injective _ reflectMark_injective]

/-- Every reflected label has the same multiplicity in the opposite chain. -/
theorem multiplicity_opposite {w k} (hk : k ∈ chains w 4) (m : Mark) :
    multiplicity w.reverse (opposite w k) (reflectMark m) = multiplicity w k m := by
  have e : (fiber (members w k) m).card = (fiber (members w.reverse (opposite w k)) (reflectMark m)).card := by
    apply Finset.card_nbij' (mirrorCharge w k) (mirrorCharge w.reverse (opposite w k))
    · intro a ha
      obtain ⟨ha, e⟩ := Finset.mem_filter.mp ha
      obtain ⟨h1, -, h3⟩ := mirror_facts hk ha
      exact Finset.mem_filter.mpr ⟨h1, by rw [h3, e]⟩
    · intro b hb
      obtain ⟨hb, e⟩ := Finset.mem_filter.mp hb
      have h3 := (mirror_facts (opposite_chain hk) hb).2.2
      refine Finset.mem_filter.mpr ⟨back_member hk hb, ?_⟩
      rw [h3, e, reflectMark_twice]
    · intro a ha; exact mirror_involutive hk (Finset.mem_filter.mp ha).1
    · intro b hb; exact back_involutive hk (Finset.mem_filter.mp hb).1
  unfold multiplicity
  rw [e]

/-- `opposite w` is injective on the rank-four chains of `w`. -/
theorem opposite_injOn (w : List Letter) : Set.InjOn (opposite w) (chains w 4) := by
  intro k hk l hl e
  have h := congrArg (opposite w.reverse) e
  rwa [opposite_twice (Finset.mem_coe.mp hk), opposite_twice (Finset.mem_coe.mp hl)] at h

/-- `opposite w` maps the rank-four chains of `w` onto those of `w.reverse`. -/
theorem chains_opposite (w : List Letter) : (chains w 4).image (opposite w) = chains w.reverse 4 := by
  ext c
  simp only [Finset.mem_image]
  constructor
  · rintro ⟨k, hk, rfl⟩; exact opposite_chain hk
  · intro hc
    have h1 := opposite_chain hc
    have h2 := opposite_twice hc
    rw [List.reverse_reverse] at h1 h2
    exact ⟨_, h1, h2⟩

/-- `opposite w` is a bijection from the rank-four chains of `w` to those of `w.reverse`. -/
theorem opposite_bijOn (w : List Letter) : Set.BijOn (opposite w) (chains w 4) (chains w.reverse 4) := by
  refine ⟨fun k hk => opposite_chain hk, opposite_injOn w, ?_⟩
  intro c hc
  have h1 := opposite_chain hc
  have h2 := opposite_twice hc
  rw [List.reverse_reverse] at h1 h2
  exact ⟨_, h1, h2⟩

/-- Transfer of a finite sum over the rank-four chains of the reversed word. -/
theorem sum_chains_opposite (w : List Letter) (f : ChainId → Int) :
    ∑ c ∈ chains w.reverse 4, f c = ∑ k ∈ chains w 4, f (opposite w k) := by
  rw [← chains_opposite w, Finset.sum_image (fun k hk l hl e => opposite_injOn w hk hl e)]

end ZiminF36.L6
