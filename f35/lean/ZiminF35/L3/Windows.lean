import ZiminF35.L3.Certified

namespace ZiminF35.L3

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

/-- The actual ordered internal runs used by all rank-three returns from
lo through hi inclusive. Widths are read from Run.size, with coordinates intact. -/
def rankThreeBand (rs : List Run) (lo hi : Nat) : List Run :=
  (rs.drop (lo-3)).take ((hi+1-lo)+2)

theorem rank_three_windows {rs : List Run} {i lo hi : Nat}
    (hc : MaximalRankAt (steps rs) 3 i lo hi) :
    let n := hi+1-lo
    let band := rankThreeBand rs lo hi
    0 < n ∧ band.length = n+2 ∧
      ∀ t, t < n → ∃ s old, (steps rs)[lo+t]? = some s ∧
        s.transition = .ret old ((band.drop t).take 3) := by
  dsimp only
  have hle := Nat.le_trans hc.left hc.right
  obtain ⟨_,_,_,first, _⟩ := chain_period_and_states hc (by decide) lo (by omega) hle
  obtain ⟨s,hs,_⟩ := hc.members hi hle (by omega)
  have last : hi < rs.length := by simpa [steps] using (List.getElem?_eq_some_iff.mp hs).1
  refine ⟨by omega, ?_, ?_⟩
  · simp only [rankThreeBand,List.length_take,List.length_drop]
    omega
  intro t ht
  obtain ⟨s,hs,rank⟩ := hc.members (lo+t) (by omega) (by omega)
  obtain ⟨pre,old,mid,close,post,layout,pos,len,hd,letter⟩ :=
    (rank_iff_window hs (by decide : 0 < 3)).mp rank
  have split : rs = (pre ++ [old]) ++ (mid ++ close :: post) := by
    simpa only [List.append_assoc,List.singleton_append] using layout
  have start : lo-3+t = (pre ++ [old]).length := by simp; omega
  have triple : ((rankThreeBand rs lo hi).drop t).take 3 = mid := by
    rw [rankThreeBand,List.drop_take,List.take_take,List.drop_drop,
      Nat.min_eq_left (by omega),start,split,List.drop_left,List.take_left' len]
  have step := step_at_append (pre ++ old :: mid) close post
  have st : (steps rs)[lo+t]? = some
      ⟨lo+t,close,longest (pre ++ old :: mid),.ret old mid⟩ := by
    rw [layout,pos]
    simpa [List.append_assoc, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm,
      classify_periodic pre hd letter] using step
  have eq := Option.some.inj (hs.symm.trans st)
  exact ⟨s,old,hs,by rw [triple,eq]⟩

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

end ZiminF35.L3
