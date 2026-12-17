import ZiminF37.L3.Final
import ZiminF37.CheckFree

/-! Concrete controls for the seven-letter scan. Keep this file outside the proof closure.
The L1 checker supplies the freeness hypotheses. All scan coordinates are zero-based. -/

namespace ZiminF37.L3Tests

private def efgabcda : List Letter := [4,5,6,0,1,2,3,0]
private def fgabcdea : List Letter := [5,6,0,1,2,3,4,0]
private def abcdefa : List Letter := [0,1,2,3,4,5,0]
private def gabcdefa : List Letter := [6,0,1,2,3,4,5,0]
private def gabcdefab : List Letter := [6,0,1,2,3,4,5,0,1]
private def abcdefga : List Letter := [0,1,2,3,4,5,6,0]
private def periodic : List Letter := [0,1,2,3,4,5,6,0,1,2,3,4,5,6,0]
private def sevenLong : List Letter := ([0,1,2,3,4,5,6] : List Letter).flatMap (List.replicate 6)

/-- The first return of rank three can enter from seven runs. -/
theorem rank_three_tail_not_bounded_by_six :
    ¬ ∀ w : List Letter, Free 3 w → ∀ a ∈ L3.scan w, a.internal.length = 3 →
      a.before.length ≤ 6 := by
  intro h
  have hw : Free 3 efgabcda := free_of_checkFree (by decide +kernel)
  have ex : ∃ a ∈ L3.scan efgabcda, a.internal.length = 3 ∧ a.before.length = 7 := by
    decide +kernel
  obtain ⟨a, ha, hr, hk⟩ := ex
  have := h _ hw a ha hr
  omega

/-- The old two-way bound at rank four misses the entry in fgabcdea. -/
theorem rank_four_tail_not_always_five_or_six :
    ¬ ∀ w : List Letter, Free 3 w → ∀ a ∈ L3.scan w, a.internal.length = 4 →
      a.before.length = 5 ∨ a.before.length = 6 := by
  intro h
  have hw : Free 3 fgabcdea := free_of_checkFree (by decide +kernel)
  have ex : ∃ a ∈ L3.scan fgabcdea, a.internal.length = 4 ∧ a.before.length = 7 := by
    decide +kernel
  obtain ⟨a, ha, hr, hk⟩ := ex
  have := h _ hw a ha hr
  omega

/-- At rank five, the first return in gabcdefa uses the full seven-run tail. -/
theorem rank_five_tail_not_always_six :
    ¬ ∀ w : List Letter, Free 3 w → ∀ a ∈ L3.scan w, a.internal.length = 5 →
      a.before.length = 6 := by
  intro h
  have hw : Free 3 gabcdefa := free_of_checkFree (by decide +kernel)
  have ex : ∃ a ∈ L3.scan gabcdefa, a.internal.length = 5 ∧ a.before.length = 7 := by
    decide +kernel
  obtain ⟨a, ha, hr, hk⟩ := ex
  have := h _ hw a ha hr
  omega

/-- Both possible rank-five entries and the rank-six entry occur on free words. -/
theorem entry_tails_realized :
    Free 3 abcdefa ∧ Free 3 gabcdefa ∧ Free 3 abcdefga ∧
    (∃ a ∈ L3.scan abcdefa, a.internal.length = 5 ∧ a.before.length = 6 ∧
      a.runId = a.chain.first) ∧
    (∃ a ∈ L3.scan gabcdefa, a.internal.length = 5 ∧ a.before.length = 7 ∧
      a.runId = a.chain.first) ∧
    (∃ a ∈ L3.scan abcdefga, a.internal.length = 6 ∧ a.before.length = 7 ∧
      a.runId = a.chain.first) := by
  exact ⟨free_of_checkFree (by decide +kernel), free_of_checkFree (by decide +kernel),
    free_of_checkFree (by decide +kernel), by decide +kernel, by decide +kernel,
    by decide +kernel⟩

/-- The next rank-five return in that same chain must enter from six runs. -/
theorem rank_five_chain_entry_and_successor :
    ∃ a ∈ L3.scan gabcdefab, ∃ b ∈ L3.scan gabcdefab,
      a.chain = b.chain ∧ a.runId = a.chain.first ∧ b.runId = a.runId + 1 ∧
      a.internal.length = 5 ∧ b.internal.length = 5 ∧
      a.before.length = 7 ∧ b.before.length = 6 := by
  have hw : Free 3 gabcdefab := free_of_checkFree (by decide +kernel)
  have ex : ∃ a ∈ L3.scan gabcdefab, ∃ b ∈ L3.scan gabcdefab,
      a.chain = b.chain ∧ a.runId = a.chain.first ∧ b.runId = a.runId + 1 ∧
      a.internal.length = 5 ∧ b.internal.length = 5 ∧ a.before.length = 7 := by
    decide +kernel
  obtain ⟨a, ha, b, hb, hc, hfirst, hnext, hra, hrb, hk⟩ := ex
  have later : b.chain.first < b.runId := by rw [← hc, hnext, hfirst]; omega
  have h := ((L3.cut_scan_chains gabcdefab hw).tails b hb).2.2 later
  exact ⟨a, ha, b, hb, hc, hfirst, hnext, hra, hrb, hk, by omega⟩

/-- One free word simultaneously attains all three global cut bounds. -/
theorem eight_pieces_realized :
    Free 3 sevenLong ∧ (L3.gaps sevenLong).length = 7 ∧
      (L3.pieces sevenLong).length = 8 ∧ (L3.deleted sevenLong).card = 14 :=
  ⟨free_of_checkFree (by decide +kernel), by decide +kernel, by decide +kernel,
    by decide +kernel⟩

/-- Apply the complete repeat interface to the two rank-six copies of abcdefga. -/
theorem rank_six_repeat :
    ∃ a ∈ L3.scan periodic, ∃ b ∈ L3.scan periodic,
      a.internal.length = 6 ∧ a.start = 0 ∧ b.start = 7 ∧ a.label = b.label ∧
      L3.RepeatFacts periodic a b := by
  have hw : Free 3 periodic := free_of_checkFree (by decide +kernel)
  have ex : ∃ a ∈ L3.scan periodic, ∃ b ∈ L3.scan periodic,
      a.internal.length = 6 ∧ a.start = 0 ∧ b.start = 7 ∧ a.label = b.label := by
    decide +kernel
  obtain ⟨a, ha, b, hb, hr, hs, ht, hm⟩ := ex
  exact ⟨a, ha, b, hb, hr, hs, ht, hm,
    (L3.cut_scan_chains periodic hw).repeats a ha b hb (by omega) hm⟩

#print axioms rank_three_tail_not_bounded_by_six
#print axioms rank_four_tail_not_always_five_or_six
#print axioms rank_five_tail_not_always_six
#print axioms entry_tails_realized
#print axioms rank_five_chain_entry_and_successor
#print axioms eight_pieces_realized
#print axioms rank_six_repeat

end ZiminF37.L3Tests
