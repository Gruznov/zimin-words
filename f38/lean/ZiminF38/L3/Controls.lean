import ZiminF38.L3.Interface

/-! Regression tests for the eight-letter scan. The small freeness certificates
use only the four starts of A in a putative ABACABA factor. -/
namespace ZiminF38.L3.Tests

set_option maxHeartbeats 0
set_option maxRecDepth 8192

private def positions (w : List Letter) (c : Letter) : List Nat :=
  (List.range w.length).filter fun i => w[i]? == some c

private def sparse (w : List Letter) : Prop :=
  ∀ c : Letter, ∀ i ∈ positions w c, ∀ j ∈ positions w c, i + 2 ≤ j →
    ∀ k ∈ positions w c, j + 2 ≤ k → ∀ l ∈ positions w c, l < k + 2

/-- Sufficient for the test vectors. Each of the three intervening words
between consecutive copies of A must have positive length. -/
private theorem free_of_sparse {w : List Letter} (h : sparse w) : Free 3 w := by
  intro bad
  obtain ⟨A, B, C, ha, hb, hc, pre, post, hw⟩ := (contains_iff_explicit w).mp bad
  obtain ⟨c, t, rfl⟩ := List.exists_cons_of_ne_nil ha
  have mark (p q : List Letter) (he : w = p ++ c :: q) : p.length ∈ positions w c := by
    rw [positions, List.mem_filter, List.mem_range, beq_iff_eq, he,
      List.getElem?_append_right (le_refl p.length)]
    simp
  let d := (c :: t) ++ B
  let e := (c :: t) ++ C
  have h₀ := mark pre (t ++ B ++ e ++ d ++ (c :: t) ++ post)
    (by simp [hw, d, e, List.append_assoc])
  have h₁ := mark (pre ++ d) (t ++ C ++ d ++ (c :: t) ++ post)
    (by simp [hw, d, e, List.append_assoc])
  have h₂ := mark (pre ++ d ++ e) (t ++ B ++ (c :: t) ++ post)
    (by simp [hw, d, e, List.append_assoc])
  have h₃ := mark (pre ++ d ++ e ++ d) (t ++ post)
    (by simp [hw, d, e, List.append_assoc])
  have hd : 2 ≤ d.length := by
    have := List.length_pos_iff.mpr hb
    simp only [d, List.length_append, List.length_cons]
    omega
  have he : 2 ≤ e.length := by
    have := List.length_pos_iff.mpr hc
    simp only [e, List.length_append, List.length_cons]
    omega
  have := h c _ h₀ _ h₁ (by rw [List.length_append]; omega)
    _ h₂ (by simp only [List.length_append]; omega) _ h₃
  simp only [List.length_append] at this
  omega

private def alphabet : List Letter := [0,1,2,3,4,5,6,7]

theorem alphabet_and_empty :
    alphabet.map encodeLetter = ['a','b','c','d','e','f','g','h'] ∧
    Free 3 ([] : List Letter) ∧ pieces [] = [] ∧ gaps [] = [] ∧
    (deleted []).card = 0 ∧ scan [] = [] :=
  ⟨by decide +kernel, free_of_length (by decide), by decide +kernel⟩

theorem six_and_seven :
    Free 3 ([7,7,7,7,7,7] : List Letter) ∧
    Contains 3 ([7,7,7,7,7,7,7] : List Letter) :=
  ⟨free_of_length (by decide), (contains_iff_explicit _).mpr
    ⟨[7], [7], [7], by decide, by decide, by decide, [], [], rfl⟩⟩

private def allLong := alphabet.flatMap (List.replicate 6)

/-- One free word attains the three cut bounds simultaneously. -/
theorem sharp_cuts :
    Free 3 allLong ∧ (gaps allLong).length = 8 ∧ (pieces allLong).length = 9 ∧
    (deleted allLong).card = 16 ∧
    (pieces allLong).map (fun J => (J.start, J.size)) =
      [(0,2),(4,4),(10,4),(16,4),(22,4),(28,4),(34,4),(40,4),(46,2)] :=
  ⟨free_of_sparse (by unfold sparse; decide +kernel), by decide +kernel⟩

/-- Even when nothing is deleted, the scan forgets the earlier piece.
The first occurrence in the next piece still uses original coordinates. -/
theorem boundary_cuts :
    pieces [7,7,7,0,0,0,0] = [⟨0,2⟩,⟨2,3⟩,⟨5,2⟩] ∧
    (deleted [7,7,7,0,0,0,0]).card = 0 ∧
    scan [7,0,0,0,7] = [] ∧
    (scan [7,7,7,0,7]).map (fun a => (a.pieceId, a.start, a.finalPos)) = [(1,2,4)] :=
  by decide +kernel

private def starts (w m : List Letter) :=
  ((scan w).filter fun a => a.label == m).map Charge.start

/-- The two allowed gaps at rank one, followed by a forbidden gap. -/
theorem rank_one_distances :
    Free 3 ([7,0,7,0,7] : List Letter) ∧ starts [7,0,7,0,7] [7,0,7] = [0,2] ∧
    Free 3 ([7,0,7,7,0,7] : List Letter) ∧ starts [7,0,7,7,0,7] [7,0,7] = [0,3] ∧
    starts [7,0,7,1,7,0,7] [7,0,7] = [0,4] ∧
    Contains 3 ([7,0,7,1,7,0,7] : List Letter) :=
  ⟨free_of_length (by decide), by decide +kernel, free_of_length (by decide),
   by decide +kernel, by decide +kernel,
   separated_occurrences (n := 2) (p := 0) (q := 4) (v := [7,0,7]) (by decide)
     (instance_two_iff.mpr ⟨[7], [0], by decide, by decide, rfl⟩)
     (by decide +kernel) (by decide +kernel) (by decide)⟩

private def rankSix : List Letter := [7,0,1,2,3,4,5,6,0,1]

theorem rank_six_entry :
    Free 3 rankSix ∧ (scan rankSix).map (fun a => (a.before.length, a.internal.length)) =
      [(8,6),(7,6)] ∧ (scan rankSix).map Charge.chain = List.replicate 2 ⟨0,6,8,9⟩ :=
  ⟨free_of_sparse (by unfold sparse; decide +kernel), by decide +kernel⟩

private def doubled := (alphabet ++ alphabet ++ [0]).flatMap (List.replicate 2)

/-- The eight phases use every letter. All seven internal sizes are two.
The repeated label has return-index distance eight and letter distance sixteen. -/
theorem doubled_rank_seven :
    Free 3 doubled ∧
    (scan doubled).map Charge.chain = List.replicate 9 ⟨0,7,8,16⟩ ∧
    (scan doubled).map (fun a => a.internal.map (·.size)) = List.replicate 9 (List.replicate 7 2) ∧
    (scan doubled).map (fun a => a.label.head?) = (alphabet ++ [0]).map some ∧
    ∃ a ∈ scan doubled, ∃ b ∈ scan doubled, a.runId = 8 ∧ b.runId = 16 ∧
      a.start = 1 ∧ b.start = 17 ∧ a.label = b.label ∧ RepeatFacts doubled a b := by
  have hw : Free 3 doubled := free_of_sparse (by unfold sparse; decide +kernel)
  have ex : ∃ a ∈ scan doubled, ∃ b ∈ scan doubled, a.runId = 8 ∧ b.runId = 16 ∧
      a.start = 1 ∧ b.start = 17 ∧ a.label = b.label := by decide +kernel
  obtain ⟨a, ha, b, hb, hr, ht, hs, hu, hm⟩ := ex
  exact ⟨hw, by decide +kernel, by decide +kernel, by decide +kernel, a, ha, b, hb,
    hr, ht, hs, hu, hm, repeat_facts hw ha hb (by omega) hm⟩

end ZiminF38.L3.Tests
