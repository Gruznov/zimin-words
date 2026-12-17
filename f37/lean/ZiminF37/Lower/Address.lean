import ZiminF37.L1

namespace ZiminF37.Lower

/-- The suffix at the absolute offset begins with this exact subtree. -/
def Placed (i : Nat) (t : PackedTree) : Prop :=
  ∃ rest : List Letter, witness.drop i = t.word ++ rest

theorem origin (t : PackedTree) (h : literalTree = t) : Placed 0 t := by
  refine ⟨[], ?_⟩
  rw [List.drop_zero, List.append_nil, ← h]
  rfl

theorem countPair (a b : PackedTree) (n m : Nat) (ha : a.count = n) (hb : b.count = m) :
    (PackedTree.join a b).count = n + m := by
  change a.count + b.count = n + m
  rw [ha, hb]

theorem leftAt (i : Nat) (a b : PackedTree)
    (h : Placed i (.join a b)) : Placed i a := by
  obtain ⟨rest, pos⟩ := h
  exact ⟨b.word ++ rest, by rw [pos, PackedTree.word_join, List.append_assoc]⟩

theorem stepAt (i n : Nat) (a : PackedTree) (rest : List Letter)
    (len : a.count = n) (pos : witness.drop i = a.word ++ rest) :
    witness.drop (i+n) = rest := by
  rw [← List.drop_drop, pos, List.drop_left' (a.word_length.trans len)]

theorem rightAt (i n : Nat) (a b : PackedTree) (len : a.count = n)
    (h : Placed i (.join a b)) : Placed (i+n) b := by
  obtain ⟨rest, pos⟩ := h
  rw [PackedTree.word_join, List.append_assoc] at pos
  exact ⟨rest, stepAt i n a _ len pos⟩

theorem ofBuffer (i : Nat) (a b : PackedTree)
    (pa : Placed i a) (pb : Placed (i+512) b) (len : a.count = 512)
    (certificate : strictStarts anchor 512 i (a.word ++ b.word) = true) :
    coveredStarts anchor 512 i (witness.drop i) = true := by
  obtain ⟨tail, ha⟩ := pa
  obtain ⟨rest, hb⟩ := pb
  have he := stepAt i 512 a tail len ha
  rw [ha, ← he, hb, ← List.append_assoc]
  exact coveredStarts_of_strict 512 i _ rest certificate

theorem join (i n m : Nat)
    (left : coveredStarts anchor n i (witness.drop i) = true)
    (right : coveredStarts anchor m (i+n) (witness.drop (i+n)) = true) :
    coveredStarts anchor (n+m) i (witness.drop i) = true :=
  coveredStarts_compose anchor n m i _ left (by simpa only [List.drop_drop] using right)

end ZiminF37.Lower
