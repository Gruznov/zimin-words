import ZiminF38.L3.Tails

/-!
# L3 · the window criterion in both directions

A return of rank `r` at run `j` is exactly a window of `p + 1` runs, `p = r + 1`, whose first `p`
letters are distinct and whose last letter equals the first. The index form below mentions only the
list of runs, not the scan state, so it can be applied verbatim to any reading of a word.
`window_charge` turns every such window in a piece into the actual charge, and `charge_window`
gives the converse.
-/

namespace ZiminF38.L3

/-- Index form of the window criterion. -/
theorem rank_iff_window_index {rs : List Run} {j k : Nat} {s : Step}
    (hs : (steps rs)[j]? = some s) (hk : 0 < k) :
    s.rank = k ↔ k+1 ≤ j ∧ Distinct ((rs.drop (j-(k+1))).take (k+1)) ∧
      (rs[j-(k+1)]?).map Run.letter = (rs[j]?).map Run.letter := by
  constructor
  · intro rank
    obtain ⟨pre,old,mid,close,post,layout,pos,len,hd,letter⟩ := (rank_iff_window hs hk).mp rank
    have base : j-(k+1) = pre.length := by omega
    have form : rs = (pre ++ old :: mid) ++ close :: post := by
      simpa only [List.append_assoc, List.cons_append] using layout
    refine ⟨by omega, ?_, ?_⟩
    · rw [base, layout, List.drop_left]
      have eq : old :: (mid ++ close :: post) = (old :: mid) ++ close :: post := rfl
      rw [eq, List.take_left' (by simp; omega)]
      exact hd
    · have hold : rs[j-(k+1)]? = some old := by
        rw [base, layout, List.getElem?_append_right (Nat.le_refl _)]
        simp
      have hclose : rs[j]? = some close := by
        rw [show j = (pre ++ old :: mid).length by simp; omega, form,
          List.getElem?_append_right (Nat.le_refl _)]
        simp
      rw [hold, hclose]
      simp [letter]
  · rintro ⟨hj, hd, hl⟩
    have hlen : j < rs.length := by
      have := (List.getElem?_eq_some_iff.mp hs).1
      simpa [steps] using this
    obtain ⟨old, mid, hom⟩ : ∃ old mid, (rs.drop (j-(k+1))).take (k+1) = old :: mid := by
      cases h : (rs.drop (j-(k+1))).take (k+1) with
      | nil =>
        have := congrArg List.length h
        simp at this
        omega
      | cons x xs => exact ⟨x, xs, rfl⟩
    have wlen : ((rs.drop (j-(k+1))).take (k+1)).length = k+1 := by simp; omega
    have midlen : mid.length = k := by
      rw [hom] at wlen
      simpa using wlen
    have e2 : (rs.drop (j-(k+1))).drop (k+1) = rs[j] :: rs.drop (j+1) := by
      rw [List.drop_drop, Nat.sub_add_cancel hj, List.drop_eq_getElem_cons hlen]
    have layout : rs = rs.take (j-(k+1)) ++ old :: (mid ++ rs[j] :: rs.drop (j+1)) := by
      calc rs = rs.take (j-(k+1)) ++ rs.drop (j-(k+1)) := (List.take_append_drop _ _).symm
        _ = rs.take (j-(k+1)) ++ ((rs.drop (j-(k+1))).take (k+1) ++
              (rs.drop (j-(k+1))).drop (k+1)) := by
          rw [List.take_append_drop (k+1) (rs.drop (j-(k+1)))]
        _ = _ := by rw [hom, e2]; simp
    have hold : rs[j-(k+1)]? = some old := by
      have := congrArg (fun l : List Run => l[0]?) hom
      simpa [List.getElem?_take_of_lt (show 0 < k+1 by omega), List.getElem?_drop] using this
    have letter : old.letter = rs[j].letter := by
      rw [hold, List.getElem?_eq_getElem hlen] at hl
      simpa using hl
    rw [hom] at hd
    refine (rank_iff_window hs hk).mpr
      ⟨rs.take (j-(k+1)), old, mid, rs[j], rs.drop (j+1), layout, ?_, midlen, hd, letter⟩
    rw [List.length_take_of_le (by omega)]
    omega

/-- Every window in the runs of a piece is the actual charge of that piece, with its literal
label and source coordinates. -/
theorem window_charge {w : List Letter} {pid : Nat} {J : Span} (hJ : (pieces w)[pid]? = some J)
    {pre : List Run} {old : Run} {mid : List Run} {close : Run} {post : List Run}
    (layout : pieceRuns w J = pre ++ old :: (mid ++ close :: post))
    (hd : Distinct (old :: mid)) (hc : old.letter = close.letter) :
    ∃ a ∈ scan w, a.pieceId = pid ∧ a.runId = pre.length + 1 + mid.length ∧ a.internal = mid ∧
      a.start = old.toSpan.stop - 1 ∧ a.finalPos = close.start ∧
      a.label = old.letter :: (mid.flatMap Run.word ++ [close.letter]) := by
  have st := step_at_append (pre ++ old :: mid) close post
  rw [classify_periodic pre hd hc] at st
  have form : (pre ++ old :: mid) ++ close :: post = pieceRuns w J := by
    rw [layout]
    simp
  rw [form] at st
  obtain ⟨a, ha, hp, hi, _, hm, hs, hf, hl⟩ := every_return_charged hJ (List.mem_of_getElem? st)
    (show Transition.ret old mid = .ret old mid from rfl)
  refine ⟨a, ha, hp, ?_, hm, hs, hf, hl⟩
  rw [hi]
  simp
  omega

/-- Conversely every charge is a window of the runs of its piece. -/
theorem charge_window {w : List Letter} {a : Charge} (ha : a ∈ scan w) :
    ∃ J pre old close post, (pieces w)[a.pieceId]? = some J ∧
      pieceRuns w J = pre ++ old :: (a.internal ++ close :: post) ∧
      a.runId = pre.length + 1 + a.internal.length ∧ Distinct (old :: a.internal) ∧
      old.letter = close.letter ∧ a.start = old.toSpan.stop - 1 ∧ a.finalPos = close.start ∧
      a.label = old.letter :: (a.internal.flatMap Run.word ++ [close.letter]) := by
  obtain ⟨o⟩ := scan_origin ha
  exact ⟨o.piece, o.pre, o.old, o.closing, o.post, o.piece_at, o.layout, o.run_id, o.distinct,
    o.letter_eq, o.start_eq, o.final_eq, o.label_eq⟩

end ZiminF38.L3
