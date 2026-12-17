import ZiminF37.L3.Occurrences

namespace ZiminF37.L3

def Run.word (r : Run) := List.replicate r.size r.letter

def unitRun (p : Nat) (c : Letter) : Run := ⟨⟨p, 1⟩, c⟩

/-- Extend the current run or emit it, without restarting the source coordinates. -/
def gather (r : Run) : List Letter → List Run
  | [] => [r]
  | c :: t =>
    if c = r.letter then gather {r with size := r.size+1} t
    else r :: gather (unitRun r.toSpan.stop c) t

def runsFrom (p : Nat) : List Letter → List Run
  | [] => []
  | c :: t => gather (unitRun p c) t

/-- The run words reconstruct the input in order. The left neighbour parameter
    records maximality across the recursive boundary. -/
inductive Tiling : Nat → Option Letter → List Letter → List Run → Prop
  | nil (p left) : Tiling p left [] []
  | cons {r : Run} {left : Option Letter} {t : List Letter} {rs : List Run}
      (positive : 0 < r.size) (different : left ≠ some r.letter)
      (rest : Tiling r.toSpan.stop (some r.letter) t rs) :
      Tiling r.start left (r.word ++ t) (r :: rs)

private theorem gather_tiling (r : Run) (t : List Letter) (left : Option Letter)
    (hp : 0 < r.size) (hd : left ≠ some r.letter) :
    Tiling r.start left (r.word ++ t) (gather r t) := by
  induction t generalizing r left with
  | nil => simpa [gather] using Tiling.cons hp hd (Tiling.nil r.toSpan.stop (some r.letter))
  | cons c t ih =>
    by_cases h : c = r.letter
    · subst c
      let r' : Run := {r with size := r.size + 1}
      have he := ih r' left (by dsimp [r']; omega) hd
      simpa [gather, r', Run.word, List.replicate_succ', List.append_assoc] using he
    · have he := ih (unitRun r.toSpan.stop c) (some r.letter) (by simp [unitRun])
          (by simpa [unitRun] using Ne.symm h)
      have rest : Tiling r.toSpan.stop (some r.letter) (c :: t)
          (gather (unitRun r.toSpan.stop c) t) := by
        simpa [unitRun, Run.word] using he
      simpa [gather, h] using Tiling.cons hp hd rest

theorem runsFrom_tiling (w : List Letter) (p : Nat) : Tiling p none w (runsFrom p w) := by
  cases w with
  | nil => exact Tiling.nil _ _
  | cons c t =>
    simpa [runsFrom, unitRun, Run.word] using
      gather_tiling (unitRun p c) t none (by simp [unitRun]) (by simp)

theorem Tiling.reconstruct {p left w rs} (h : Tiling p left w rs) :
    rs.flatMap Run.word = w := by
  induction h with
  | nil => rfl
  | cons hp hd rest ih => simp [ih]

private theorem Tiling.first_ne {p left w rs} (h : Tiling p left w rs) :
    ∀ a : Letter, left = some a → w.head? ≠ some a := by
  cases h with
  | nil => simp
  | @cons r left t rs hp hd rest =>
    intro a hl
    have hn : r.size ≠ 0 := by omega
    have ne : r.letter ≠ a := by rintro rfl; exact hd hl
    simpa [Run.word, List.head?_append, List.head?_replicate, hn] using ne

/-- Each emitted run is maximal in the original word, even if it is first or last. -/
private theorem Tiling.original_maximal {p left t rs} (h : Tiling p left t rs)
    (pre : List Letter) (pos : pre.length = p) (prev : pre.getLast? = left) :
    ∀ r ∈ rs, MaxRun (pre ++ t) r := by
  induction h generalizing pre with
  | nil => simp
  | @cons r left t rs hp hd rest ih =>
    intro s hs
    rcases List.mem_cons.mp hs with he | he
    · subst s
      refine ⟨hp, ⟨pre, t, by simp [Run.word, List.append_assoc], pos⟩, ?_, ?_⟩
      · by_cases hz : r.start = 0
        · exact Or.inl hz
        · right
          rw [List.getElem?_append_left (by omega : r.start-1 < pre.length), ← pos,
              ← List.getLast?_eq_getElem?, prev]
          exact hd
      · have ht := rest.first_ne r.letter rfl
        rw [List.getElem?_append_right (by omega : pre.length ≤ r.start + r.size),
            show r.start + r.size - pre.length = r.size by omega,
            List.getElem?_append_right (by simp [Run.word] : r.word.length ≤ r.size)]
        simpa [Run.word, ← List.head?_eq_getElem?] using ht
    · have hpos : (pre ++ r.word).length = r.toSpan.stop := by simp [pos, Run.word, Span.stop]
      have hp' : r.size ≠ 0 := by omega
      have hlast : (pre ++ r.word).getLast? = some r.letter := by
        simp [List.getLast?_append, Run.word, List.getLast?_replicate, hp']
      simpa [List.append_assoc] using ih (pre ++ r.word) hpos hlast s he

theorem maximal_of_mem_runs {w : List Letter} {r : Run} (hr : r ∈ runsFrom 0 w) :
    MaxRun w r := by
  simpa using (runsFrom_tiling w 0).original_maximal [] rfl rfl r hr

/-- Source cut interval [lo,hi): a zero-width interval still separates pieces. -/
def gap (r : Run) : Span := ⟨r.start + 2, r.size - 4⟩

def runGaps (rs : List Run) : List Span :=
  (rs.filter (fun r => decide (3 ≤ r.size))).map gap

def gaps (w : List Letter) := runGaps (runsFrom 0 w)

/-- Each gap closes a piece; a final piece runs up to the end of the word. -/
def between (finish cursor : Nat) : List Span → List Span
  | [] => [⟨cursor, finish - cursor⟩]
  | g :: gs => ⟨cursor, g.start - cursor⟩ :: between finish g.stop gs

def pieces (w : List Letter) : List Span :=
  if w.isEmpty then [] else between w.length 0 (gaps w)

def deleted (w : List Letter) : Finset Nat :=
  ((gaps w).flatMap (fun g => (List.range g.size).map (g.start + ·))).toFinset

/-- Ordered gaps with endpoints in the original coordinate range. -/
inductive OrderedGaps (finish : Nat) : Nat → List Span → Prop
  | nil {p} (h : p ≤ finish) : OrderedGaps finish p []
  | cons {p g gs} (h : p ≤ g.start) (tail : OrderedGaps finish g.stop gs) :
      OrderedGaps finish p (g :: gs)

private theorem Tiling.gaps_ordered {p left w rs} (h : Tiling p left w rs) :
    ∀ q, q ≤ p → OrderedGaps (p + w.length) q (runGaps rs) := by
  induction h with
  | nil p left =>
    intro q hq
    simpa [runGaps] using (OrderedGaps.nil hq)
  | @cons r left t rs hp hd ht ih =>
    intro q hq
    have e : r.start + (r.word ++ t).length = r.toSpan.stop + t.length := by
      simp [Run.word, Span.stop, Nat.add_assoc]
    rw [e]
    by_cases hlong : 3 ≤ r.size
    · simp [runGaps, hlong]
      apply OrderedGaps.cons (by simp [gap]; omega)
      exact ih (gap r).stop (by simp [gap, Span.stop]; omega)
    · simpa [runGaps, hlong] using ih q (by dsimp [Span.stop]; omega)

theorem ordered_gaps (w : List Letter) : OrderedGaps w.length 0 (gaps w) := by
  simpa [gaps] using (runsFrom_tiling w 0).gaps_ordered 0 (Nat.le_refl 0)

theorem between_length (finish p : Nat) (gs : List Span) :
    (between finish p gs).length = gs.length + 1 := by
  induction gs generalizing p with
  | nil => rfl
  | cons g gs ih => simp [between, ih]

theorem between_accounting {finish p gs} (h : OrderedGaps finish p gs) :
    p + ((between finish p gs).map Span.size).sum + (gs.map Span.size).sum = finish := by
  induction h with
  | nil hp =>
    simp [between]
    omega
  | @cons p g gs hg tail ih =>
    simp only [between, List.map_cons, List.sum_cons]
    dsimp [Span.stop] at ih ⊢
    omega

theorem Tiling.starts_after {p left w rs} (h : Tiling p left w rs) :
    ∀ r ∈ rs, p ≤ r.start := by
  induction h with
  | nil => simp
  | @cons r left t rs hp hd ht ih =>
    intro s hs
    rcases List.mem_cons.mp hs with he | he
    · simp [he]
    · have h' := ih s he
      dsimp [Span.stop] at h'
      omega

theorem Tiling.ordered_starts {p left w rs} (h : Tiling p left w rs) :
    rs.Pairwise (fun a b => a.start < b.start) := by
  induction h with
  | nil => exact .nil
  | @cons r left t rs hp hd ht ih =>
    refine .cons (fun s hs => ?_) ih
    have h' := ht.starts_after s hs
    dsimp [Span.stop] at h'
    omega

/-- At most one long run per letter, hence at most seven cuts over `Fin 7`. -/
theorem gaps_length_le_seven {w : List Letter} (hw : Free 3 w) : (gaps w).length ≤ 7 := by
  let long := (runsFrom 0 w).filter (fun r => decide (3 ≤ r.size))
  have hs : long.Pairwise (fun a b => a.start < b.start) :=
    (runsFrom_tiling w 0).ordered_starts.filter _
  have hn : (long.map Run.letter).Nodup := by
    apply List.pairwise_map.mpr
    apply hs.imp_of_mem
    intro a b ha hb hab eq
    obtain ⟨ma, la⟩ := List.mem_filter.mp ha
    obtain ⟨mb, lb⟩ := List.mem_filter.mp hb
    have same := longRun_start_unique hw (maximal_of_mem_runs ma) (maximal_of_mem_runs mb)
      eq (by simpa using la) (by simpa using lb)
    omega
  have hc : long.length ≤ 7 := by simpa [Letter] using hn.length_le_card
  simpa [gaps, runGaps, long] using hc

theorem pieces_length_le_eight {w : List Letter} (hw : Free 3 w) : (pieces w).length ≤ 8 := by
  have h := gaps_length_le_seven hw
  unfold pieces
  split
  · decide
  · rw [between_length]
    omega

theorem gap_size_le_two {w : List Letter} (hw : Free 3 w) {g : Span} (hg : g ∈ gaps w) :
    g.size ≤ 2 := by
  obtain ⟨r, hr, rfl⟩ := List.mem_map.mp hg
  have h := maxRun_size_le_six hw (maximal_of_mem_runs (List.mem_filter.mp hr).1)
  dsimp [gap]
  omega

private theorem widths_le (gs : List Span) (h : ∀ g ∈ gs, g.size ≤ 2) :
    (gs.map Span.size).sum ≤ 2 * gs.length := by
  induction gs with
  | nil => simp
  | cons g gs ih =>
    have h₀ := h g List.mem_cons_self
    have h₁ := ih (fun x hx => h x (List.mem_cons_of_mem _ hx))
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    omega

theorem deleted_card_le_fourteen {w : List Letter} (hw : Free 3 w) : (deleted w).card ≤ 14 := by
  have h₀ := gaps_length_le_seven hw
  have h₁ := widths_le (gaps w) (fun _ hg => gap_size_le_two hw hg)
  let positions := (gaps w).flatMap (fun g => (List.range g.size).map (g.start + ·))
  have h₂ : positions.toFinset.card ≤ positions.length := List.toFinset_card_le _
  have e : positions.length = ((gaps w).map Span.size).sum := by
    simp [positions, List.length_flatMap, Function.comp_def]
  change positions.toFinset.card ≤ 14
  omega

/-- The gap at a broken adjacency. This formulation retains zero-width gaps. -/
private theorem broken_at_gap {finish p gs} (h : OrderedGaps finish p gs) {u : Nat}
    (hlo : p ≤ u) (hhi : u+1 < finish)
    (broken : ¬ ∃ J ∈ between finish p gs, J.Has u ∧ J.Has (u+1)) :
    ∃ g ∈ gs, g.start ≤ u+1 ∧ u < g.stop := by
  induction h with
  | @nil p hp =>
    exfalso
    apply broken
    exact ⟨⟨p,finish-p⟩, by simp [between], by dsimp [Span.Has, Span.stop]; omega⟩
  | @cons p g gs hg tail ih =>
    by_cases hfirst : u+1 < g.start
    · exfalso
      apply broken
      exact ⟨⟨p, g.start-p⟩, by simp [between], by dsimp [Span.Has, Span.stop]; omega⟩
    · by_cases hnext : g.stop ≤ u
      · obtain ⟨g', hm, hb⟩ := ih hnext (by
          rintro ⟨J, hJ, h₁, h₂⟩
          exact broken ⟨J, List.mem_cons_of_mem _ hJ, h₁, h₂⟩)
        exact ⟨g', List.mem_cons_of_mem _ hm, hb⟩
      · exact ⟨g, List.mem_cons_self, by omega, by omega⟩

theorem cut_boundary {w : List Letter} (_hw : Free 3 w) {u : Nat} (hu : u+1 < w.length)
    (h : ¬ ∃ J ∈ pieces w, J.Has u ∧ J.Has (u+1)) :
    ∃ r : Run, MaxRun w r ∧ 3 ≤ r.size ∧ r.Has u ∧ r.Has (u+1) := by
  have hn : w ≠ [] := by rintro rfl; simp at hu
  have hpieces : pieces w = between w.length 0 (gaps w) := by
    cases w <;> simp_all [pieces]
  rw [hpieces] at h
  obtain ⟨g, hg, h₁, h₂⟩ := broken_at_gap (ordered_gaps w) (Nat.zero_le u) hu h
  obtain ⟨r, hr, rfl⟩ := List.mem_map.mp hg
  have hm := List.mem_filter.mp hr
  have hlong : 3 ≤ r.size := by simpa using hm.2
  refine ⟨r, maximal_of_mem_runs hm.1, hlong, ?_, ?_⟩ <;>
    dsimp [Run.Has, Span.Has, Span.stop, gap] at * <;> omega

/-- Where two identical labels touch, the outside letters differ from c on
    both sides of the pair cc. No zero-width or positive-width cut can
    separate the two occurrences across this pair. -/
theorem short_bridge {w : List Letter} (hw : Free 3 w) {u : Nat} {c : Letter}
    (hu : u+1 < w.length) (hc : w[u]? = some c)
    (left : w[u-1]? ≠ some c) (right : w[u+2]? ≠ some c) :
    ∃ J ∈ pieces w, J.Has u ∧ J.Has (u+1) := by
  by_contra h
  obtain ⟨r, hr, hlong, h₁, h₂⟩ := cut_boundary hw hu h
  have he : r.letter = c := Option.some.inj ((hr.letterAt h₁).symm.trans hc)
  rcases h₁ with ⟨hstart, hend⟩
  change u < r.start + r.size at hend
  by_cases hlt : r.start < u
  · apply left
    rw [← he]
    exact hr.letterAt (by dsimp [Run.Has, Span.Has, Span.stop]; omega)
  · apply right
    rw [← he]
    exact hr.letterAt (by dsimp [Run.Has, Span.Has, Span.stop]; omega)


private theorem OrderedGaps.ends {f p gs} (h : OrderedGaps f p gs) : p ≤ f := by
  induction h with
  | nil hp => exact hp
  | @cons p g gs hp tail ih => dsimp [Span.stop] at ih; omega

private theorem OrderedGaps.gap_bounds {f p gs} (h : OrderedGaps f p gs) :
    ∀ g ∈ gs, p ≤ g.start ∧ g.stop ≤ f := by
  induction h with
  | nil => simp
  | @cons p g gs hp tail ih =>
    intro k hk
    rcases List.mem_cons.mp hk with rfl | hk
    · exact ⟨hp, tail.ends⟩
    · obtain ⟨h₁,h₂⟩ := ih k hk
      exact ⟨by dsimp [Span.stop] at h₁; omega, h₂⟩

private theorem OrderedGaps.piece_bounds {f p gs} (h : OrderedGaps f p gs) :
    ∀ J ∈ between f p gs, p ≤ J.start ∧ J.stop ≤ f := by
  induction h with
  | nil hp => simp [between, Span.stop]; omega
  | @cons p g gs hp tail ih =>
    intro J hJ
    rcases List.mem_cons.mp hJ with rfl | hJ
    · have he := tail.ends
      dsimp [Span.stop] at *
      omega
    · obtain ⟨h₁,h₂⟩ := ih J hJ
      exact ⟨by dsimp [Span.stop] at h₁; omega, h₂⟩

private theorem OrderedGaps.pieces_order {f p gs} (h : OrderedGaps f p gs) :
    (between f p gs).Pairwise (fun J K => J.stop ≤ K.start) := by
  induction h with
  | nil => simp [between]
  | @cons p g gs hp tail ih =>
    apply List.Pairwise.cons _ ih
    intro K hK
    have hc := (tail.piece_bounds K hK).1
    dsimp [Span.stop] at *
    omega

private theorem OrderedGaps.avoid {f p gs} (h : OrderedGaps f p gs) :
    ∀ J ∈ between f p gs, ∀ g ∈ gs, J.stop ≤ g.start ∨ g.stop ≤ J.start := by
  induction h with
  | nil => simp
  | @cons p g gs hp tail ih =>
    intro J hJ k hk
    rcases List.mem_cons.mp hJ with rfl | hJ <;>
      rcases List.mem_cons.mp hk with rfl | hk
    · left; dsimp [Span.stop]; omega
    · have hc := (tail.gap_bounds k hk).1
      left; dsimp [Span.stop] at *; omega
    · exact Or.inr (tail.piece_bounds J hJ).1
    · exact ih J hJ k hk

private theorem OrderedGaps.cover {f p gs} (h : OrderedGaps f p gs) {i : Nat}
    (hi : p ≤ i) (hf : i < f) :
    (∃ J ∈ between f p gs, J.Has i) ∨ ∃ g ∈ gs, g.Has i := by
  induction h with
  | @nil p hp =>
    left
    exact ⟨⟨p, f-p⟩, by simp [between], by dsimp [Span.Has, Span.stop]; omega⟩
  | @cons p g gs hp tail ih =>
    by_cases hpre : i < g.start
    · left
      exact ⟨⟨p,g.start-p⟩, List.mem_cons_self, by dsimp [Span.Has, Span.stop]; omega⟩
    · by_cases hpost : g.stop ≤ i
      · rcases ih hpost with ⟨J,hJ,hI⟩ | ⟨k,hk,hI⟩
        · exact Or.inl ⟨J, List.mem_cons_of_mem _ hJ, hI⟩
        · exact Or.inr ⟨k, List.mem_cons_of_mem _ hk, hI⟩
      · exact Or.inr ⟨g, List.mem_cons_self, by dsimp [Span.Has]; omega⟩

private theorem mem_between_of_piece {w : List Letter} {J : Span} (hJ : J ∈ pieces w) :
    J ∈ between w.length 0 (gaps w) := by
  unfold pieces at hJ
  split at hJ
  · contradiction
  · exact hJ

theorem piece_bounded {w : List Letter} {J : Span} (hJ : J ∈ pieces w) :
    J.stop ≤ w.length :=
  ((ordered_gaps w).piece_bounds J (mem_between_of_piece hJ)).2

theorem pieces_avoid_gap {w : List Letter} {J g : Span} (hJ : J ∈ pieces w)
    (hg : g ∈ gaps w) : J.stop ≤ g.start ∨ g.stop ≤ J.start :=
  (ordered_gaps w).avoid J (mem_between_of_piece hJ) g hg

theorem pieces_ordered (w : List Letter) :
    (pieces w).Pairwise (fun J K => J.stop ≤ K.start) := by
  unfold pieces
  split
  · exact .nil
  · exact (ordered_gaps w).pieces_order

theorem piece_index_unique {w : List Letter} {i k u : Nat} {J K : Span}
    (hi : (pieces w)[i]? = some J) (hk : (pieces w)[k]? = some K)
    (hJ : J.Has u) (hK : K.Has u) : i = k := by
  obtain ⟨h₁, rfl⟩ := List.getElem?_eq_some_iff.mp hi
  obtain ⟨h₂, rfl⟩ := List.getElem?_eq_some_iff.mp hk
  have hp := List.pairwise_iff_getElem.mp (pieces_ordered w)
  rcases lt_trichotomy i k with hl | he | hr
  · have h := hp i k h₁ h₂ hl
    obtain ⟨_,hJ⟩ := hJ
    obtain ⟨hK,_⟩ := hK
    omega
  · exact he
  · have h := hp k i h₂ h₁ hr
    obtain ⟨hJ,_⟩ := hJ
    obtain ⟨_,hK⟩ := hK
    omega

def Span.positions (g : Span) := (List.range g.size).map (g.start + ·)

private theorem Span.mem_positions {g : Span} {i : Nat} : i ∈ g.positions ↔ g.Has i := by
  simp only [Span.positions, List.mem_map, List.mem_range, Span.Has, Span.stop]
  constructor
  · rintro ⟨j,hj,rfl⟩
    omega
  · rintro ⟨h₁,h₂⟩
    exact ⟨i-g.start, by omega, by omega⟩

private theorem Span.positions_nodup (g : Span) : g.positions.Nodup := by
  apply List.pairwise_map.mpr
  exact List.nodup_range.imp (by intro a b hab he; apply hab; omega)

private theorem OrderedGaps.positions_nodup {f p gs} (h : OrderedGaps f p gs) :
    (gs.flatMap Span.positions).Nodup := by
  induction h with
  | nil => simp
  | @cons p g gs hp tail ih =>
    apply List.pairwise_append.mpr
    refine ⟨g.positions_nodup, ih, ?_⟩
    intro a ha b hb
    obtain ⟨k,hk,hb⟩ := List.mem_flatMap.mp hb
    have h₁ := (Span.mem_positions.mp ha).2
    have h₂ := (Span.mem_positions.mp hb).1
    have h₃ := (tail.gap_bounds k hk).1
    omega

theorem deleted_iff {w : List Letter} {i : Nat} :
    i ∈ deleted w ↔ ∃ g ∈ gaps w, g.Has i := by
  change i ∈ ((gaps w).flatMap Span.positions).toFinset ↔ _
  simp [List.mem_flatMap, Span.mem_positions]

theorem deleted_card_eq (w : List Letter) : (deleted w).card = ((gaps w).map Span.size).sum := by
  change ((gaps w).flatMap Span.positions).toFinset.card = _
  rw [List.toFinset_card_of_nodup (ordered_gaps w).positions_nodup]
  simp [List.length_flatMap, Span.positions, Function.comp_def]

theorem piece_factor {w : List Letter} {J : Span} (h : J ∈ pieces w) :
    OccursAt ((w.drop J.start).take J.size) w J.start := by
  have h₁ := piece_bounded h
  change J.start + J.size ≤ w.length at h₁
  have hlen : ((w.drop J.start).take J.size).length = J.size := by simp; omega
  exact occursAt_iff_take_drop.mpr ⟨by simpa [hlen] using h₁, by rw [hlen]⟩

/-- Each source position belongs to exactly one kept piece or to the deleted set. -/
theorem piece_or_deleted {w : List Letter} {i : Nat} (hi : i < w.length) :
    i ∈ deleted w ↔ ¬ ∃ J ∈ pieces w, J.Has i := by
  constructor
  · intro hd
    obtain ⟨g,hg,hI⟩ := deleted_iff.mp hd
    rintro ⟨J,hJ,hK⟩
    have h := pieces_avoid_gap hJ hg
    obtain ⟨a,b⟩ := hI
    obtain ⟨c,d⟩ := hK
    omega
  · intro hn
    cases w with
    | nil => simp at hi
    | cons c w =>
      rcases (ordered_gaps (c :: w)).cover (Nat.zero_le i) hi with ⟨J,hJ,hI⟩ | h
      · exact (hn ⟨J, by simpa [pieces] using hJ, hI⟩).elim
      · exact deleted_iff.mpr h

theorem cut_length (w : List Letter) :
    w.length = (deleted w).card + ((pieces w).map Span.size).sum := by
  rw [deleted_card_eq]
  cases w with
  | nil => rfl
  | cons c w =>
    have h := between_accounting (ordered_gaps (c :: w))
    simp only [Nat.zero_add] at h
    simpa [pieces, Nat.add_comm] using h.symm

structure CutPartition (w : List Letter) (Js : List Span) (D : Finset Nat) : Prop where
  ordered : Js.Pairwise (fun J K => J.stop ≤ K.start)
  bounded : ∀ J ∈ Js, J.stop ≤ w.length
  factors : ∀ J ∈ Js, OccursAt ((w.drop J.start).take J.size) w J.start
  deleted_bounded : ∀ i ∈ D, i < w.length
  partition : ∀ i < w.length, i ∈ D ↔ ¬ ∃ J ∈ Js, J.Has i
  unique_piece : ∀ {i k u : Nat} {J K : Span}, Js[i]? = some J → Js[k]? = some K →
    J.Has u → K.Has u → i = k
  accounting : w.length = D.card + (Js.map Span.size).sum
  part_count : Js.length ≤ 8
  deletion_count : D.card ≤ 14
  boundary : ∀ u, u+1 < w.length → (¬ ∃ J ∈ Js, J.Has u ∧ J.Has (u+1)) →
    ∃ r : Run, MaxRun w r ∧ 3 ≤ r.size ∧ r.Has u ∧ r.Has (u+1)

theorem cut_partition (w : List Letter) (hw : Free 3 w) : CutPartition w (pieces w) (deleted w) := by
  refine ⟨pieces_ordered w, fun _ h => piece_bounded h, fun _ h => piece_factor h, ?_,
    fun _ hi => piece_or_deleted hi, fun hi hk hJ hK => piece_index_unique hi hk hJ hK,
    cut_length w, pieces_length_le_eight hw, deleted_card_le_fourteen hw, fun _ hu => cut_boundary hw hu⟩
  intro i hi
  obtain ⟨g,hg,hI⟩ := deleted_iff.mp hi
  exact lt_of_lt_of_le hI.2 ((ordered_gaps w).gap_bounds g hg).2

end ZiminF37.L3
