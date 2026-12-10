import ZiminF34.L5.Deficiency

set_option maxRecDepth 8192

namespace ZiminF34.L5
open L2 L3

/-- Zero-based return offset. The Option keeps an out-of-range lookup distinct. -/
def markAt (w : List Letter) (k : ChainId) (i : Nat) := (L4.hitAt w k i).map key

theorem member_offset {w k} (hk : k ∈ chains w 3) {i : Nat} (hi : i < L4.nReturns k) :
    ∃ a ∈ members w k, a.runId = k.first + i :=
  member_at hk (by omega) (by unfold L4.nReturns at hi; omega)

theorem markAt_eq {w k a i} (ha : a ∈ members w k) (ix : a.runId = k.first+i) :
    markAt w k i = some (key a) := by simp [markAt,L4.hit_eq ha ix]

theorem mark_spacing {w k} (hw : Free 3 w) (hk : k ∈ chains w 3) {i j : Nat}
    (hi : i < L4.nReturns k) (hj : j < L4.nReturns k) (hij : i < j)
    (he : markAt w k i = markAt w k j) : j = i + 4 := by
  obtain ⟨a,ha,ia⟩ := member_offset hk hi
  obtain ⟨b,hb,ib⟩ := member_offset hk hj
  rw [markAt_eq ha ia,markAt_eq hb ib] at he
  have ra := (member_rank ha).trans (chain_data hk).1
  have rb := (member_rank hb).trans (chain_data hk).1
  rcases key_repeat hw (mem_members.mp ha).1 (mem_members.mp hb).1 (Option.some.inj he) with e | ⟨_,h|h⟩
  · subst b; omega
  · omega
  · omega

theorem doubled_partner {w k i} (hw : Free 3 w) (hk : k ∈ chains w 3) (hi : i < L4.nReturns k)
    (hd : ∀ a ∈ members w k, a.runId = k.first+i → count w (key a) = 2) :
    ∃ j < L4.nReturns k, j ≠ i ∧ markAt w k j = markAt w k i := by
  classical
  obtain ⟨a,ha,ia⟩ := member_offset hk hi
  have two := hd a ha ia
  let f := fiber (actual w) (key a)
  have hc : f.card = 2 := two
  obtain ⟨b,hb,ne⟩ : ∃ b ∈ f, b ≠ a := by
    by_contra! h
    have : f.card ≤ 1 := Finset.card_le_one.mpr fun u hu v hv => (h u hu).trans (h v hv).symm
    omega
  obtain ⟨hb,eq⟩ := Finset.mem_filter.mp hb
  have bs := mem_actual.mp hb
  have same : b.chain = k := by
    rcases key_repeat hw bs (mem_members.mp ha).1 eq with h | h
    · exact (ne h).elim
    · exact h.1.trans (mem_members.mp ha).2
  have bm := mem_members.mpr ⟨bs,same⟩
  have bi := L4.member_interval bm
  let j := b.runId - k.first
  have bj : b.runId = k.first+j := by dsimp [j]; omega
  refine ⟨j,by unfold L4.nReturns; omega,?_,?_⟩
  · intro h
    exact ne (eq_at_index bs (mem_members.mp ha).1 (same.trans (mem_members.mp ha).2.symm) (by omega))
  · rw [markAt_eq bm bj,markAt_eq ha ia,eq]

/-- Perfect matching on one residue progression forces its first edge, then
the first edge after each matched pair. No assumption on the other residues. -/
theorem progression_pairs {α : Type} {N r : Nat} {f : Nat → α} (hr : r < 4)
    (gap : ∀ i < N, ∀ j < N, i < j → f i = f j → j = i+4)
    (mate : ∀ i < N, i % 4 = r → ∃ j < N, j ≠ i ∧ f j = f i) :
    ∀ b, 8*b+r < N → 8*b+r+4 < N ∧ f (8*b+r) = f (8*b+r+4) := by
  intro b
  induction b with
  | zero =>
    simp only [Nat.mul_zero,Nat.zero_add]
    intro h
    obtain ⟨j,hj,hne,he⟩ := mate r h (Nat.mod_eq_of_lt hr)
    rcases lt_or_gt_of_ne hne with lt | gt
    · have := gap j hj r h lt he; omega
    · have := gap r h j hj gt he.symm
      exact ⟨by omega,by simpa [← this] using he.symm⟩
  | succ b ih =>
    rw [Nat.mul_succ]
    intro h
    let i := 8*b+8+r
    have hi : i < N := h
    obtain ⟨j,hj,hne,he⟩ := mate i hi (by dsimp [i]; omega)
    rcases lt_or_gt_of_ne hne with lt | gt
    · have prev := ih (by omega)
      have := gap j hj i hi lt he
      have jj : j = 8*b+r+4 := by dsimp [i] at *; omega
      have eq := prev.2.trans ((congrArg f jj).symm.trans he)
      have := gap _ (by omega) _ hi (by dsimp [i]; omega) eq
      dsimp [i] at *
      omega
    · have eq := gap i hi j hj gt he.symm
      exact ⟨by dsimp [i] at eq; omega,by simpa [eq,i] using he.symm⟩

theorem physical_pairs {w k} (hw : Free 3 w) (hk : k ∈ chains w 3) (hd : Doubled w k)
    {r : Nat} (hr : r < 4) (b : Nat) (hb : 8*b+r < L4.nReturns k) :
    8*b+r+4 < L4.nReturns k ∧ markAt w k (8*b+r) = markAt w k (8*b+r+4) := by
  apply progression_pairs hr (fun _ hi _ hj lt eq => mark_spacing hw hk hi hj lt eq) _ b hb
  intro i hi _
  exact doubled_partner hw hk hi (fun a ha _ => hd _ (Finset.mem_image_of_mem _ ha))

theorem eight_dvd {w k} (hw : Free 3 w) (hk : k ∈ chains w 3) (hd : Doubled w k) :
    8 ∣ L4.nReturns k := by
  let n := L4.nReturns k
  by_contra h
  have nz : n % 8 ≠ 0 := by intro e; exact h (Nat.dvd_of_mod_eq_zero e)
  have first := (physical_pairs hw hk hd (r := 0) (by decide) (n/8)
    (by change 8*(n/8)+0 < n; omega)).1
  change 8*(n/8)+0+4 < n at first
  have last := (physical_pairs hw hk hd (r := 3) (by decide) (n/8)
    (by change 8*(n/8)+3 < n; omega)).1
  change 8*(n/8)+3+4 < n at last
  omega

end ZiminF34.L5
