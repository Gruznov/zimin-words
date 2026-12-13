import ZiminF36.L6.Pieces

/-!
# L6 · corresponding pieces of the two readings

`Mirror xs ys` is the correspondence of the runs of a piece of `w` with the runs of the matching
piece of `w.reverse`: the run letters are reversed, and every run that is not at an end of the
piece keeps its block (letter and length) at the mirrored index. The lengths of the two end
fragments are deliberately not related. A run of length three is cut as `2 + 1` in each reading,
so the reversal of a finished fragment `1 + 2` differs from the fragment of the reversed word; for
lengths four to six both readings keep `2` and `2`. Literal equality of reversed pieces is
therefore false in general (negative control `ReversedPieces`), and `Mirror` keeps exactly what the
internal windows need.

`piece_mirror`: the piece with index `pid` of `w` corresponds to the piece with index
`h − 1 − pid` of `w.reverse`, where `h` is the common number of pieces (`pieces_reverse_length`).

Ported from `ZiminF35/L5/Mirror.lean`; `shape` is replaced by `L4.block`.
-/

namespace ZiminF36.L6
open L3 L4

structure Mirror (xs ys : List Run) : Prop where
  letters : ys.map Run.letter = (xs.map Run.letter).reverse
  inside : ∀ i j, i + j + 1 = xs.length → 0 < i → 0 < j → (ys.map block)[j]? = (xs.map block)[i]?

theorem Mirror.length_eq {xs ys} (h : Mirror xs ys) : ys.length = xs.length := by
  simpa using congrArg List.length h.letters

theorem Mirror.symm {xs ys} (h : Mirror xs ys) : Mirror ys xs := by
  refine ⟨by simp [h.letters], ?_⟩
  intro j i eq hj hi
  have := h.length_eq
  exact (h.inside i j (by omega) hi hj).symm

theorem Mirror.letter_at {xs ys} (h : Mirror xs ys) {i j} (eq : i + j + 1 = xs.length) :
    (ys.map Run.letter)[j]? = (xs.map Run.letter)[i]? := by
  rw [h.letters]; apply List.getElem?_reverse'; simp; omega

private theorem core_at {A B C : List Block} {i} (hA : A.length ≤ 1) (hC : C.length ≤ 1)
    (h : 0 < i) (end' : i + 1 < (A ++ B ++ C).length) :
    (A ++ B ++ C)[i]? = B[i - A.length]? := by
  simp only [List.length_append] at end'
  rw [List.getElem?_append_left (by simp; omega), List.getElem?_append_right (by omega)]

private theorem tips (s : Side) : (leftTip s).length = (rightTip s).length ∧ (leftTip s).length ≤ 1 ∧
    (leftTip s).map Prod.fst = ((rightTip s).map Prod.fst).reverse := by
  cases s <;> exact ⟨rfl, by simp [leftTip], rfl⟩

/-- The pieces of `w` and of `w.reverse` correspond in opposite order. -/
theorem piece_mirror {w : List Letter} {pid J} (hj : (pieces w)[pid]? = some J) :
    ∃ K, (pieces w.reverse)[(pieces w).length - 1 - pid]? = some K ∧
      Mirror (pieceRuns w J) (pieceRuns w.reverse K) := by
  have ne : w ≠ [] := by rintro rfl; simp [pieces] at hj
  have ip := (List.getElem?_eq_some_iff.mp hj).1
  have W := piece_count ne
  obtain ⟨l, m, r, e, hl, hr, short, idx⟩ := view_exists (original w) pid (by omega)
  obtain ⟨K, hK, hs⟩ := view_piece ne e hl hr short
  rw [idx, hj] at hK
  cases Option.some.inj hK
  have er : original w.reverse = raw r m.reverse l := by
    simp [original_reverse, e, raw, List.append_assoc]
  obtain ⟨J', hJ', hs'⟩ := view_piece (by simpa using ne : w.reverse ≠ []) er hr hl (by simpa using short)
  have cm : countLong m = 0 := by
    change (m.filter _).length = 0
    simp only [List.length_eq_zero_iff, List.filter_eq_nil_iff]
    intro a ha; simp; exact short a ha
  have sum : countLong (original w) = countLong (before l) + countLong (before r) := by
    simp [e, raw, cm]
  refine ⟨J', by rwa [show (pieces w).length - 1 - pid = countLong (before r) by omega], ?_⟩
  have T := tips l; have U := tips r
  have mapped (rs : List Run) : (rs.map block).map Prod.fst = rs.map Run.letter := by
    simp [List.map_map, block, Function.comp_def]
  refine ⟨?_, ?_⟩
  · rw [← mapped, ← mapped (pieceRuns w J), hs', hs]
    simp [clipped, List.reverse_append, T.2.2, U.2.2, List.append_assoc]
  · intro i j eq hi hj
    have E := congrArg List.length hs
    simp [clipped] at E
    rw [hs', hs]; unfold clipped
    rw [core_at U.2.1 (T.1 ▸ T.2.1) hj (by simp; omega), core_at T.2.1 (U.1 ▸ U.2.1) hi (by simp; omega)]
    apply List.getElem?_reverse'; omega

/-- Both readings have the same number of pieces. -/
theorem pieces_reverse_length (w : List Letter) : (pieces w.reverse).length = (pieces w).length := by
  by_cases ne : w = []
  · simp [ne]
  · simp [piece_count ne, piece_count (by simpa using ne : w.reverse ≠ []), original_reverse]

/-- Corresponding pieces have the same number of runs. -/
theorem piece_mirror_length {w : List Letter} {pid J} (hj : (pieces w)[pid]? = some J) :
    ∃ K, (pieces w.reverse)[(pieces w).length - 1 - pid]? = some K ∧
      (pieceRuns w.reverse K).length = (pieceRuns w J).length := by
  obtain ⟨K, hK, H⟩ := piece_mirror hj
  exact ⟨K, hK, H.length_eq⟩

end ZiminF36.L6
