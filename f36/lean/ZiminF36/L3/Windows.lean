import ZiminF36.L3.Certified

namespace ZiminF36.L3

/-- The matching run is at one-based position skipped.length + 1 in the actual tail. -/
theorem charge_return_index {w : List Letter} {a : Charge} (ha : a ∈ scan w) :
    ∃ skipped old, a.before = skipped ++ old :: a.internal ∧
      1 ≤ skipped.length + 1 ∧ skipped.length + 1 < a.before.length ∧
      a.internal.length = a.before.length - (skipped.length + 1) ∧
      a.before.drop (skipped.length + 1) = a.internal := by
  obtain ⟨o⟩ := scan_origin ha
  obtain ⟨pre, he⟩ := o.suffix
  have pos := o.rank_bounds.1
  refine ⟨pre, o.old, he.symm, by omega, ?_, ?_, ?_⟩
  · rw [← he]; simp; omega
  · rw [← he]; simp; omega
  · rw [← he, List.drop_append]; simp

/-- A return emits exactly one charge with this endpoint on the common scan. -/
theorem unique_return_charge {w : List Letter} {pid : Nat} {J : Span}
    (hj : (pieces w)[pid]? = some J) {s : Step}
    (hs : s ∈ steps (pieceRuns w J)) {old : Run} {mid : List Run}
    (hr : s.transition = .ret old mid) :
    ∃! a, a ∈ scan w ∧ a.pieceId = pid ∧ a.runId = s.runId ∧
      a.before = s.before ∧ a.internal = mid ∧ a.finalPos = s.closing.start := by
  obtain ⟨a, ha, hp, hi, hb, hm, _, hf, _⟩ := every_return_charged hj hs hr
  refine ⟨a, ⟨ha,hp,hi,hb,hm,hf⟩, ?_⟩
  rintro b ⟨h,_,_,_,_,e⟩
  exact charge_eq_of_finalPos h ha (e.trans hf.symm)

/-- Read the oriented order from the first period in the piece. At displacement
d from its beginning the letter is exactly the letter at phase d modulo p. -/
theorem chain_phase {rs : List Run} {k i lo hi : Nat}
    (hc : MaximalRankAt (steps rs) k i lo hi) (hk : 0 < k) :
    let p := k+1
    let base := lo-p
    Distinct ((rs.drop base).take p) ∧
      ∀ d, base + d ≤ hi →
        (rs[base+d]?).map Run.letter = (rs[base+d%p]?).map Run.letter := by
  dsimp only
  have hle := Nat.le_trans hc.left hc.right
  obtain ⟨s, hs, rank⟩ := hc.members lo (by omega) hle
  obtain ⟨pre,old,mid,close,post,layout,pos,len,hd,_⟩ := (rank_iff_window hs hk).mp rank
  have base : lo-(k+1) = pre.length := by omega
  constructor
  · rw [base, layout, List.drop_left]
    have eq : old :: (mid ++ close :: post) = (old :: mid) ++ close :: post := rfl
    rw [eq, List.take_left' (by simp; omega)]
    exact hd
  · intro d
    induction d using Nat.strong_induction_on with
    | h d ih =>
      intro bound
      by_cases small : d < k+1
      · rw [Nat.mod_eq_of_lt small]
      · let j := lo-(k+1)+d
        obtain ⟨_,_,_,_,period,_⟩ := chain_period_and_states hc hk j (by dsimp [j]; omega) bound
        have prev : j-(k+1) = lo-(k+1)+(d-(k+1)) := by dsimp [j]; omega
        rw [prev] at period
        exact period.symm.trans (by
          rw [Nat.mod_eq_sub_mod (a := d) (b := k+1) (by omega)]
          exact ih (d-(k+1)) (by omega) (by omega))

/-- The actual ordered internal runs used by all rank-k returns from lo through hi
inclusive. For `n = hi+1-lo` returns this is a block of `n + (k-1)` consecutive runs of the piece,
starting `k` runs before the first closing run. Widths are read from `Run.size`, with coordinates. -/
def rankBand (rs : List Run) (k lo hi : Nat) : List Run :=
  (rs.drop (lo-k)).take ((hi+1-lo)+(k-1))

/-- Every return of a maximal rank-k interval reads its k internal runs from the common band,
with offset t for the t-th return. The opening and closing runs are the actual runs of the piece. -/
theorem rank_windows {rs : List Run} {k i lo hi : Nat}
    (hc : MaximalRankAt (steps rs) k i lo hi) (hk : 0 < k) :
    let n := hi+1-lo
    let band := rankBand rs k lo hi
    0 < n ∧ band.length = n+(k-1) ∧
      ∀ t, t < n → ∃ s old, (steps rs)[lo+t]? = some s ∧
        s.transition = .ret old ((band.drop t).take k) ∧
        rs[lo+t-(k+1)]? = some old ∧ rs[lo+t]? = some s.closing := by
  dsimp only
  have hle := Nat.le_trans hc.left hc.right
  obtain ⟨_,_,_,first, _⟩ := chain_period_and_states hc hk lo (by omega) hle
  obtain ⟨s,hs,_⟩ := hc.members hi hle (by omega)
  have last : hi < rs.length := by simpa [steps] using (List.getElem?_eq_some_iff.mp hs).1
  refine ⟨by omega, ?_, ?_⟩
  · simp only [rankBand,List.length_take,List.length_drop]
    omega
  intro t ht
  obtain ⟨s,hs,rank⟩ := hc.members (lo+t) (by omega) (by omega)
  obtain ⟨pre,old,mid,close,post,layout,pos,len,hd,letter⟩ :=
    (rank_iff_window hs hk).mp rank
  have split : rs = (pre ++ [old]) ++ (mid ++ close :: post) := by
    simpa only [List.append_assoc,List.singleton_append] using layout
  have form : rs = (pre ++ old :: mid) ++ close :: post := by
    simpa only [List.append_assoc,List.cons_append] using layout
  have start : lo-k+t = (pre ++ [old]).length := by simp; omega
  have window : ((rankBand rs k lo hi).drop t).take k = mid := by
    rw [rankBand,List.drop_take,List.take_take,List.drop_drop,
      Nat.min_eq_left (by omega),start,split,List.drop_left,List.take_left' len]
  have step := step_at_append (pre ++ old :: mid) close post
  have st : (steps rs)[lo+t]? = some
      ⟨lo+t,close,longest (pre ++ old :: mid),.ret old mid⟩ := by
    rw [layout,pos]
    simpa [List.append_assoc, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm,
      classify_periodic pre hd letter] using step
  have eq := Option.some.inj (hs.symm.trans st)
  have oldAt : rs[lo+t-(k+1)]? = some old := by
    rw [show lo+t-(k+1) = pre.length by omega, layout,
      List.getElem?_append_right (Nat.le_refl _)]
    simp
  have closeAt : rs[lo+t]? = some close := by
    rw [show lo+t = (pre ++ old :: mid).length by simp; omega, form,
      List.getElem?_append_right (Nat.le_refl _)]
    simp
  refine ⟨s,old,hs,by rw [window,eq],oldAt,by rw [eq]; exact closeAt⟩

/-- The rank-three band of the five-letter interface: `N + 2` runs. -/
abbrev rankThreeBand (rs : List Run) (lo hi : Nat) : List Run := rankBand rs 3 lo hi

theorem rank_three_windows {rs : List Run} {i lo hi : Nat}
    (hc : MaximalRankAt (steps rs) 3 i lo hi) :
    let n := hi+1-lo
    let band := rankThreeBand rs lo hi
    0 < n ∧ band.length = n+2 ∧
      ∀ t, t < n → ∃ s old, (steps rs)[lo+t]? = some s ∧
        s.transition = .ret old ((band.drop t).take 3) := by
  obtain ⟨hn, hlen, wins⟩ := rank_windows hc (by decide : 0 < 3)
  exact ⟨hn, hlen, fun t ht =>
    let ⟨s, old, h₁, h₂, _, _⟩ := wins t ht
    ⟨s, old, h₁, h₂⟩⟩

/-- The real windows of the maximal chain of an arbitrary charge, for each of the five ranks.
The band, all windows with their actual opening and closing runs, the actual entry tails, the
oriented cyclic order of the first period and the phase law are read from the same scan. There is
no bound on the number of returns. -/
theorem charge_windows {w : List Letter} {a : Charge} (ha : a ∈ scan w) :
    ∃ J, (pieces w)[a.pieceId]? = some J ∧
      let rs := pieceRuns w J
      let k := a.internal.length
      let lo := a.chain.first
      let hi := a.chain.last
      let n := hi+1-lo
      let band := rankBand rs k lo hi
      lo ≤ a.runId ∧ a.runId ≤ hi ∧ 0 < n ∧ band.length = n+(k-1) ∧
      (∀ r ∈ band, 0 < r.size ∧ r.size ≤ 2) ∧
      (∀ t, t < n → ∃ s old, (steps rs)[lo+t]? = some s ∧
        s.transition = .ret old ((band.drop t).take k) ∧
        rs[lo+t-(k+1)]? = some old ∧ rs[lo+t]? = some s.closing ∧
        k+1 ≤ s.before.length ∧ s.before.length ≤ 6 ∧ (0 < t → s.before.length = k+1)) ∧
      Distinct ((rs.drop (lo-(k+1))).take (k+1)) ∧
      ∀ d, lo-(k+1)+d ≤ hi →
        (rs[lo-(k+1)+d]?).map Run.letter = (rs[lo-(k+1)+d%(k+1)]?).map Run.letter := by
  obtain ⟨J,hJ,hc,_⟩ := return_chain_unique ha
  obtain ⟨o⟩ := scan_origin ha
  have hk := o.rank_bounds.1
  obtain ⟨hn,hlen,wins⟩ := rank_windows hc hk
  refine ⟨J,hJ,hc.left,hc.right,hn,hlen,?_,?_,chain_phase hc hk⟩
  · intro r h
    apply piece_run_short (List.mem_of_getElem? hJ)
    exact List.mem_of_mem_drop (List.mem_of_mem_take h)
  · intro t ht
    obtain ⟨s,old,hs,tr,oldAt,closeAt⟩ := wins t ht
    obtain ⟨s',hs',_,lower,upper,later⟩ :=
      chain_entry_states hc hk (a.chain.first+t) (by omega) (by omega)
    rw [hs] at hs'
    cases hs'
    exact ⟨s,old,hs,tr,oldAt,closeAt,lower,upper,fun h => later (by omega)⟩

/-- Extract the band, bounded widths, all triples, and their phases directly
from one emitted charge. There is no bound on the number of returns here. -/
theorem charge_three_windows {w : List Letter} {a : Charge}
    (ha : a ∈ scan w) (hr : a.internal.length = 3) :
    ∃ J, (pieces w)[a.pieceId]? = some J ∧
      let rs := pieceRuns w J
      let lo := a.chain.first
      let hi := a.chain.last
      let n := hi+1-lo
      let band := rankThreeBand rs lo hi
      0 < n ∧ band.length = n+2 ∧ (∀ r ∈ band, 0 < r.size ∧ r.size ≤ 2) ∧
      (∀ t, t < n → ∃ s old, (steps rs)[lo+t]? = some s ∧
        s.transition = .ret old ((band.drop t).take 3)) ∧
      Distinct ((rs.drop (lo-4)).take 4) ∧
      ∀ d, lo-4+d ≤ hi →
        (rs[lo-4+d]?).map Run.letter = (rs[lo-4+d%4]?).map Run.letter := by
  obtain ⟨J,hJ,hc,_⟩ := return_chain_unique ha
  rw [hr] at hc
  obtain ⟨hn,hlen,triples⟩ := rank_three_windows hc
  refine ⟨J,hJ,hn,hlen,?_,triples,chain_phase hc (by decide)⟩
  intro r h
  apply piece_run_short (List.mem_of_getElem? hJ)
  exact List.mem_of_mem_drop (List.mem_of_mem_take h)

end ZiminF36.L3
