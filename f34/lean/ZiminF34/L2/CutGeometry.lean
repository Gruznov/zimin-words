import ZiminF34.L2.CutShort

namespace ZiminF34.L2

theorem Tiling.ordered_runs {p left w rs} (h : Tiling p left w rs) :
    rs.Pairwise (fun a b => a.toSpan.stop ≤ b.start) := by
  induction h with
  | nil => exact .nil
  | @cons r left t rs hp hd ht ih => exact .cons ht.starts_after ih

private theorem MaxRun.size_eq_of_start {w : List Letter} {r s : Run}
    (hr : MaxRun w r) (hs : MaxRun w s) (hstart : r.start = s.start)
    (hc : r.letter = s.letter) : r.size = s.size := by
  have hp := hr.positive
  have hq := hs.positive
  rcases lt_trichotomy r.size s.size with h | h | h
  · have hin : s.Has (r.start+r.size) := by dsimp [Run.Has, Span.Has, Span.stop]; omega
    exact (hr.right ((hs.letterAt hin).trans (congrArg some hc.symm))).elim
  · exact h
  · have hin : r.Has (s.start+s.size) := by dsimp [Run.Has, Span.Has, Span.stop]; omega
    exact (hs.right ((hr.letterAt hin).trans (congrArg some hc))).elim

/-- All maximal source runs are emitted by the run decomposition. -/
theorem mem_runs_of_maximal {w : List Letter} {r : Run} (hr : MaxRun w r) :
    r ∈ runsFrom 0 w := by
  have hp := hr.positive
  have hfit := hr.occurrence.fits
  simp only [List.length_replicate] at hfit
  obtain ⟨s,hs,hcover⟩ := (runsFrom_tiling w 0).covers_letter (i := r.start) (by omega) (by omega)
  have hm := maximal_of_mem_runs hs
  have hpos : r.Has r.start := by dsimp [Run.Has, Span.Has, Span.stop]; omega
  have hc : r.letter = s.letter :=
    Option.some.inj ((hr.letterAt hpos).symm.trans (hm.letterAt hcover))
  obtain ⟨hs₀,hs₁⟩ := hcover
  have eqStart : r.start = s.start := by
    by_contra hn
    have hin : s.Has (r.start-1) := by
      dsimp [Run.Has, Span.Has, Span.stop] at *
      omega
    rcases hr.left with hz | hh
    · omega
    · exact hh ((hm.letterAt hin).trans (congrArg some hc.symm))
  have eqSize := hr.size_eq_of_start hm eqStart hc
  have eqRun : r = s := by cases r with | mk R c => cases s with | mk S d =>
                               cases R; cases S; simp_all
  exact eqRun ▸ hs

theorem long_run_unique {w : List Letter} (hw : Free 3 w) {r s : Run}
    (hr : MaxRun w r) (hs : MaxRun w s) (hc : r.letter = s.letter)
    (hl : 3 ≤ r.size) (hl' : 3 ≤ s.size) : r = s := by
  have h₁ := longRun_start_unique hw hr hs hc hl hl'
  have h₂ := hr.size_eq_of_start hs h₁ hc
  cases r with | mk R c => cases s with | mk S d =>
    cases R; cases S; simp_all

private theorem Tiling.pieces_positive {p left w rs} (h : Tiling p left w rs) :
    ∀ q, q ≤ p → q < p + w.length →
      ∀ J ∈ between (p + w.length) q (runGaps rs), 0 < J.size := by
  induction h with
  | nil p left =>
    intro q hq hfin
    simp [runGaps, between] at *
    omega
  | @cons r left t rs hp hd ht ih =>
    intro q hq hfin
    have e : r.start + (r.word ++ t).length = r.toSpan.stop + t.length := by
      simp [Run.word, Span.stop, Nat.add_assoc]
    have hfin' : q < r.toSpan.stop + t.length := e ▸ hfin
    rw [e]
    by_cases hlong : 3 ≤ r.size
    · have htail : (gap r).stop < r.toSpan.stop := by dsimp [gap, Span.stop]; omega
      have h := ih (gap r).stop (Nat.le_of_lt htail) (by omega)
      intro J hJ
      change J ∈ between _ _ _ at hJ
      simp [runGaps, hlong, between] at hJ
      rcases hJ with rfl | hm
      · dsimp [gap]; omega
      · exact h J hm
    · have h₁ : q ≤ r.toSpan.stop := by dsimp [Span.stop]; omega
      simpa [runGaps, hlong] using ih q h₁ hfin'

theorem piece_positive {w : List Letter} {J : Span} (hJ : J ∈ pieces w) : 0 < J.size := by
  cases w with
  | nil => simp [pieces] at hJ
  | cons c w =>
    apply (runsFrom_tiling (c::w) 0).pieces_positive 0 (Nat.le_refl _) (by simp) J
    simpa [pieces, gaps] using hJ

/-- Find both neighbours of a specified gap without merging equal endpoints. -/
private theorem bracket_gap {f q lo hi : Nat} {g : Span} {pre post : List Span}
    (hlo : q ≤ lo) (hleft : lo ≤ g.start) (_hright : g.stop ≤ hi) (hhi : hi ≤ f)
    (hp : ∀ a ∈ pre, a.stop ≤ lo) (hs : ∀ b ∈ post, hi ≤ b.start) :
    ∃ before J K afters, between f q (pre ++ g :: post) = before ++ J :: K :: afters ∧
      J.start ≤ lo ∧ J.stop = g.start ∧ K.start = g.stop ∧ hi ≤ K.stop := by
  induction pre generalizing q with
  | nil =>
    cases post with
    | nil =>
      refine ⟨[], ⟨q,g.start-q⟩, ⟨g.stop,f-g.stop⟩, [], rfl, hlo, ?_, rfl, ?_⟩ <;>
        dsimp [Span.stop] at * <;> omega
    | cons b bs =>
      have hb := hs b List.mem_cons_self
      refine ⟨[], ⟨q,g.start-q⟩, ⟨g.stop,b.start-g.stop⟩, between f b.stop bs,
        rfl, hlo, ?_, rfl, ?_⟩ <;> dsimp [Span.stop] at * <;> omega
  | cons a as ih =>
    obtain ⟨ps,J,K,ss,he,hJ,hE,hK,hR⟩ :=
      ih (q := a.stop) (hp a List.mem_cons_self) (fun b hb => hp b (List.mem_cons_of_mem _ hb))
    refine ⟨⟨q,a.start-q⟩ :: ps,J,K,ss,?_,hJ,hE,hK,hR⟩
    simp only [List.cons_append, between, he]

/-- Every maximal long run has the designated two neighbouring pieces. The
first contains both leading positions, and the second contains precisely the
last `min (r.size - 2) 2` positions of this run. The intervening deletion
can have zero width while these pieces are still consecutive list entries. -/
theorem long_run_cut {w : List Letter} {r : Run} (hr : MaxRun w r) (hl : 3 ≤ r.size) :
    ∃ before J K afters, pieces w = before ++ J :: K :: afters ∧
      J.start ≤ r.start ∧ J.stop = r.start + 2 ∧
      K.start = r.start + 2 + (r.size - 4) ∧ r.toSpan.stop ≤ K.stop ∧
      K.start + min (r.size - 2) 2 = r.toSpan.stop := by
  obtain ⟨pre,post,he⟩ := List.append_of_mem (mem_runs_of_maximal hr)
  have hpw := (runsFrom_tiling w 0).ordered_runs
  rw [he] at hpw
  obtain ⟨_,hs,hp⟩ := List.pairwise_append.mp hpw
  have hprev : ∀ a ∈ runGaps pre, a.stop ≤ r.start := by
    intro a ha
    obtain ⟨b,hb,rfl⟩ := List.mem_map.mp ha
    obtain ⟨hb',bLong⟩ := List.mem_filter.mp hb
    have lb : 3 ≤ b.size := by simpa using bLong
    have rel := hp b hb' r List.mem_cons_self
    dsimp [gap, Span.stop] at *
    omega
  have hnext : ∀ a ∈ runGaps post, r.toSpan.stop ≤ a.start := by
    intro a ha
    obtain ⟨b,hb,rfl⟩ := List.mem_map.mp ha
    have rel := (List.pairwise_cons.mp hs).1 b (List.mem_filter.mp hb).1
    dsimp [gap]; omega
  have hf := hr.occurrence.fits
  simp only [List.length_replicate] at hf
  obtain ⟨ps,J,K,ss,ep,hJ,hE,hK,hR⟩ := bracket_gap
    (f := w.length) (q := 0) (lo := r.start) (hi := r.toSpan.stop) (g := gap r)
    (by omega) (by dsimp [gap]; omega) (by dsimp [gap,Span.stop]; omega) hf hprev hnext
  have ew : w.isEmpty = false := by cases w <;> simp_all
  have eg : gaps w = runGaps pre ++ gap r :: runGaps post := by simp [gaps, he, runGaps, hl]
  refine ⟨ps,J,K,ss,by simpa [pieces, ew, eg] using ep,hJ,hE,hK,hR,?_⟩
  rw [hK]
  dsimp [gap, Span.stop]
  omega

end ZiminF34.L2
