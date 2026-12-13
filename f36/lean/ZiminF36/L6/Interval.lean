import ZiminF36.L6.Window

/-!
# L6 · maximal rank-four chains and their opposites

Under `Mirror` a maximal interval `[lo, hi]` of rank-four steps around `i` becomes the maximal
interval `[n + 4 − hi, n + 4 − lo]` around `n + 4 − i` of the corresponding piece (`maximal_reverse`):
members by `mirror_window`, and maximality because a rank-four step just outside the reversed
interval would mirror to one just outside the original interval.

`opposite w k` is the chain of `w.reverse` in the corresponding piece `h − 1 − k.pieceId` with the
mirrored interval. For a chain `k ∈ chains w 4`, every return `a` of `k` has its partner in
`opposite w k` at run `n + 4 − a.runId` with label `reflectMark (key a)` (`opposite_member`), so
`opposite w k ∈ chains w.reverse 4` (`opposite_chain`), and `opposite w.reverse (opposite w k) = k`
(`opposite_twice`).

Adapted from `ZiminF35/L5/Interval.lean` (rank three, offset `n + 3`).
-/

namespace ZiminF36.L6
open L3 L4

private def RankAt (rs : List Run) (i : Nat) := ∃ s, (steps rs)[i]? = some s ∧ s.rank = 4

private theorem rank_range {rs j} (h : RankAt rs j) : 5 ≤ j ∧ j < rs.length := by
  obtain ⟨_, m⟩ := window_rank.mp h; exact window_range m

private theorem rank_opposite {rs ss j} (H : Mirror rs ss) (h : RankAt rs j) :
    RankAt ss (rs.length + 4 - j) := by
  obtain ⟨m, M⟩ := window_rank.mp h; exact window_rank.mpr ⟨_, mirror_window H M⟩

/-- A maximal rank-four interval of one reading is a maximal interval of the other. -/
theorem maximal_reverse {rs ss i lo hi} (H : Mirror rs ss) (C : MaximalRankAt (steps rs) 4 i lo hi) :
    let n := rs.length
    MaximalRankAt (steps ss) 4 (n + 4 - i) (n + 4 - hi) (n + 4 - lo) := by
  dsimp only
  have low := C.left; have high := C.right; have E := H.length_eq
  have start := rank_range (C.members lo (by omega) (by omega))
  have finish := rank_range (C.members hi (by omega) (by omega))
  refine ⟨by omega, by omega, ?_, ?_, ?_⟩
  · intro j hj hj'
    have other := rank_opposite H (C.members (rs.length + 4 - j) (by omega) (by omega))
    rwa [show rs.length + 4 - (rs.length + 4 - j) = j by omega] at other
  · intro j eq t st h
    have B : RankAt ss j := ⟨t, st, h⟩
    have lim := rank_range B
    obtain ⟨s, hs, r⟩ := rank_opposite H.symm B
    rw [show ss.length + 4 - j = hi + 1 by omega] at hs
    exact C.after s hs r
  · intro t st h
    have B : RankAt ss (rs.length + 4 - lo + 1) := ⟨t, st, h⟩
    have lim := rank_range B
    obtain ⟨s, hs, r⟩ := rank_opposite H.symm B
    apply C.before _ (by omega) s hs r

/-- The number of runs of piece `pid` (zero outside the cut). -/
def runCount (w : List Letter) (pid : Nat) :=
  (((pieces w)[pid]?).map (fun J => (pieceRuns w J).length)).getD 0

/-- The chain of `w.reverse` matching a rank-four chain of `w`: mirrored piece and interval. -/
def opposite (w : List Letter) (k : ChainId) : ChainId :=
  let n := runCount w k.pieceId
  ⟨(pieces w).length - 1 - k.pieceId, 4, n + 4 - k.last, n + 4 - k.first⟩

theorem opposite_member {w k} (hk : k ∈ chains w 4) {a} (ha : a ∈ members w k) :
    ∃ b ∈ members w.reverse (opposite w k),
      b.runId = runCount w k.pieceId + 4 - a.runId ∧ key b = reflectMark (key a) := by
  obtain ⟨hm, rfl⟩ := mem_members.mp ha
  obtain ⟨o⟩ := scan_origin hm
  have rank := o.chain_fields.2.symm.trans (chain_data hk).1
  have pid := o.chain_fields.1
  obtain ⟨K, hK, H⟩ := piece_mirror o.piece_at
  have mw := mirror_window H (window_of_charge o rank)
  obtain ⟨b, hb, bpid, bidx, rb, keyb⟩ := charge_of_window hK mw
  obtain ⟨q⟩ := scan_origin hb
  have same : q.piece = K := Option.some.inj (q.piece_at.symm.trans (bpid ▸ hK))
  have C := o.maximal_chain; rw [rank] at C
  have D := q.maximal_chain; rw [same, rb, bidx] at D
  obtain ⟨fst, lst⟩ := D.unique (maximal_reverse H C)
  have n : runCount w a.chain.pieceId = (pieceRuns w o.piece).length := by
    simp [runCount, pid, o.piece_at]
  have cid : b.chain = opposite w a.chain := by
    have p := q.chain_fields.1.trans bpid; have r := q.chain_fields.2.trans rb
    unfold opposite
    rw [n, pid]
    have mk (z : ChainId) : z = ⟨z.pieceId, z.rank, z.first, z.last⟩ := rfl
    exact (mk b.chain).trans (by rw [p, r, fst, lst])
  exact ⟨b, mem_members.mpr ⟨hb, cid⟩, by simpa [n] using bidx, keyb⟩

/-- The opposite of a rank-four chain is a rank-four chain of the reversed word. -/
theorem opposite_chain {w k} (hk : k ∈ chains w 4) : opposite w k ∈ chains w.reverse 4 := by
  obtain ⟨a, ha⟩ := (chain_data hk).2
  obtain ⟨b, hb, _⟩ := opposite_member hk ha
  obtain ⟨hs, he⟩ := mem_members.mp hb
  exact Finset.mem_image.mpr ⟨b, mem_row.mpr ⟨hs, (member_rank hb).trans rfl⟩, he⟩

/-- Bounds of a rank-four chain in its piece. -/
theorem chain_bounds {w k} (hk : k ∈ chains w 4) :
    5 ≤ k.first ∧ k.first ≤ k.last ∧ k.last < runCount w k.pieceId := by
  obtain ⟨a, ha⟩ := (chain_data hk).2
  obtain ⟨hs, rfl⟩ := mem_members.mp ha
  obtain ⟨o⟩ := scan_origin hs
  have C := o.maximal_chain
  rw [o.chain_fields.2.symm.trans (chain_data hk).1] at C
  have le := le_trans C.left C.right
  obtain ⟨_, l⟩ := window_rank.mp (C.members _ (by rfl) le)
  obtain ⟨_, h⟩ := window_rank.mp (C.members _ le (by rfl))
  exact ⟨(window_range l).1, le, by simpa [runCount, o.chain_fields.1, o.piece_at] using (window_range h).2⟩

/-- Corresponding pieces have the same number of runs. -/
theorem opposite_runCount {w k} (hk : k ∈ chains w 4) :
    runCount w.reverse (opposite w k).pieceId = runCount w k.pieceId := by
  obtain ⟨a, ha⟩ := (chain_data hk).2
  obtain ⟨hm, rfl⟩ := mem_members.mp ha
  obtain ⟨o⟩ := scan_origin hm
  have pid := o.chain_fields.1
  obtain ⟨K, hK, H⟩ := piece_mirror o.piece_at
  simp [runCount, opposite, pid, hK, o.piece_at, H.length_eq]

/-- Applying the correspondence twice returns the original chain. -/
theorem opposite_twice {w k} (hk : k ∈ chains w 4) : opposite w.reverse (opposite w k) = k := by
  obtain ⟨B1, B2, B3⟩ := chain_bounds hk
  have R := opposite_runCount hk
  have P : k.pieceId < (pieces w).length := by
    by_contra h
    have : runCount w k.pieceId = 0 := by
      simp [runCount, List.getElem?_eq_none (by omega : (pieces w).length ≤ k.pieceId)]
    omega
  have rank := (chain_data hk).1
  apply ChainId.ext_fields
  · simp only [opposite, pieces_reverse_length]; omega
  · simp only [opposite]; omega
  · simp only [opposite] at R ⊢; rw [R]; omega
  · simp only [opposite] at R ⊢; rw [R]; omega

/-- The two endpoints of the opposite chain. -/
theorem opposite_fields {w k} (hk : k ∈ chains w 4) :
    (opposite w k).pieceId = (pieces w).length - 1 - k.pieceId ∧ (opposite w k).rank = 4 ∧
      (opposite w k).first = runCount w k.pieceId + 4 - k.last ∧
      (opposite w k).last = runCount w k.pieceId + 4 - k.first :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Maximality is preserved: the chain and its opposite are maximal rank-four intervals of
corresponding pieces. -/
theorem opposite_maximal {w k} (hk : k ∈ chains w 4) :
    ∃ J K, (pieces w)[k.pieceId]? = some J ∧ (pieces w.reverse)[(opposite w k).pieceId]? = some K ∧
      Mirror (pieceRuns w J) (pieceRuns w.reverse K) ∧
      MaximalRankAt (steps (pieceRuns w J)) 4 k.first k.first k.last ∧
      MaximalRankAt (steps (pieceRuns w.reverse K)) 4 (opposite w k).first (opposite w k).first
        (opposite w k).last := by
  obtain ⟨a, ha⟩ := (chain_data hk).2
  obtain ⟨hm, rfl⟩ := mem_members.mp ha
  obtain ⟨o⟩ := scan_origin hm
  have pid := o.chain_fields.1
  obtain ⟨K, hK, H⟩ := piece_mirror o.piece_at
  have C := o.maximal_chain
  rw [o.chain_fields.2.symm.trans (chain_data hk).1] at C
  have C' := C.move (j := a.chain.first) (le_refl _) (le_trans C.left C.right)
  have D := maximal_reverse H C'
  have n : runCount w a.chain.pieceId = (pieceRuns w o.piece).length := by
    simp [runCount, pid, o.piece_at]
  refine ⟨o.piece, K, by rw [pid]; exact o.piece_at, by simp only [opposite, pid]; exact hK, H, C', ?_⟩
  have M := D.move (j := (pieceRuns w o.piece).length + 4 - a.chain.last) (le_refl _) (by
    have := C.left; have := C.right; omega)
  simpa only [opposite, n] using M

end ZiminF36.L6
