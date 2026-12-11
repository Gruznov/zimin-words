import ZiminF35.L3.Scan

namespace ZiminF35.L3

private theorem distinct_concat {rs : List Run} {r : Run} :
    Distinct (rs ++ [r]) ↔ Distinct rs ∧ r.letter ∉ rs.map Run.letter := by
  simp [Distinct, List.Nodup, List.pairwise_append]

private theorem suffix_extend {u v : List Run} (h : u <:+ v) (r : Run) :
    u ++ [r] <:+ v ++ [r] := List.suffix_concat_iff.mpr (Or.inr ⟨_, rfl, h⟩)

private theorem largest_suffix {rs best : List Run} (hs : best <:+ rs) (hd : Distinct best)
    (hmax : ∀ t, t <:+ rs → Distinct t → t <:+ best) : longest rs = best := by
  have h := longest_spec rs
  exact (hmax _ h.1 h.2.1).eq_of_length_le (h.2.2 _ hs hd).sublist.length_le

theorem longest_eq_nil_iff (rs : List Run) : longest rs = [] ↔ rs = [] := by
  constructor
  · intro hn
    by_contra h
    let r := rs.getLast h
    have suf : [r] <:+ rs := ⟨rs.dropLast, List.dropLast_concat_getLast h⟩
    have hs := (longest_spec rs).2.2 [r] suf (by simp [Distinct])
    rw [hn] at hs
    simp at hs
  · rintro rfl; rfl

theorem classify_first_iff (before : List Run) (c : Letter) :
    classify before c = .first ↔ before = [] := by
  cases before with
  | nil => simp [classify]
  | cons r rs =>
    cases h : (r :: rs).dropWhile (fun x => x.letter != c) <;> simp [classify, h]

private theorem absent_iff_drop_eq_nil (before : List Run) (c : Letter) :
    before.dropWhile (fun x => x.letter != c) = [] ↔ c ∉ before.map Run.letter := by
  induction before with
  | nil => simp
  | cons r rs ih =>
    by_cases h : r.letter = c <;> simp [h, Ne.symm, ih]

theorem classify_new_iff (before : List Run) (c : Letter) :
    classify before c = .newLetter ↔ before ≠ [] ∧ c ∉ before.map Run.letter := by
  cases before with
  | nil => simp [classify]
  | cons r rs =>
    rw [← absent_iff_drop_eq_nil]
    cases h : (r :: rs).dropWhile (fun s => s.letter != c) <;> simp [classify, h]

theorem longest_fresh {rs : List Run} {r : Run} (hf : r.letter ∉ (longest rs).map Run.letter) :
    longest (rs ++ [r]) = longest rs ++ [r] := by
  apply largest_suffix (suffix_extend (longest_spec rs).1 r)
    (distinct_concat.mpr ⟨(longest_spec rs).2.1, hf⟩)
  intro t ht hd
  rcases List.suffix_concat_iff.mp ht with rfl | ⟨u, rfl, hu⟩
  · exact List.nil_suffix
  · exact suffix_extend ((longest_spec rs).2.2 u hu (distinct_concat.mp hd).1) r

theorem longest_return {rs : List Run} {r old : Run} {mid : List Run}
    (h : classify (longest rs) r.letter = .ret old mid) :
    longest (rs ++ [r]) = mid ++ [r] := by
  obtain ⟨hs, hc⟩ := classify_return h
  have hfull := hs.trans (longest_spec rs).1
  have hmid := (List.suffix_cons old mid).trans hfull
  have hnodup := (hs.map Run.letter).sublist.nodup
    (show ((longest rs).map Run.letter).Nodup from (longest_spec rs).2.1)
  have hd := List.nodup_cons.mp hnodup
  apply largest_suffix (suffix_extend hmid r) (distinct_concat.mpr ⟨hd.2, hc ▸ hd.1⟩)
  intro t ht hdt
  rcases List.suffix_concat_iff.mp ht with rfl | ⟨u, rfl, hu⟩
  · exact List.nil_suffix
  · apply suffix_extend
    apply List.suffix_of_suffix_length_le hu hmid
    by_contra hlong
    have ho := List.suffix_of_suffix_length_le hfull hu
      (show (old :: mid).length ≤ u.length by simp; omega)
    have hm : old ∈ u := ho.sublist.subset List.mem_cons_self
    exact (distinct_concat.mp hdt).2 (List.mem_map.mpr ⟨old, hm, hc⟩)

end ZiminF35.L3
