import ZiminF36.L1

namespace ZiminF36.Lower

-- The equality below checks this sequence against the already accepted tree.
set_option maxRecDepth 8192
set_option maxHeartbeats 4000000

def pieces : List PackedTree := [
  chunk000, chunk001, chunk002, chunk003, chunk004, chunk005, chunk006, chunk007,
  chunk008, chunk009, chunk010, chunk011, chunk012, chunk013, chunk014, chunk015,
  chunk016, chunk017, chunk018, chunk019, chunk020, chunk021, chunk022, chunk023,
  chunk024, chunk025, chunk026, chunk027, chunk028, chunk029, chunk030, chunk031,
  chunk032, chunk033, chunk034, chunk035, chunk036, chunk037, chunk038, chunk039,
  chunk040, chunk041, chunk042, chunk043, chunk044, chunk045, chunk046, chunk047,
  chunk048, chunk049, chunk050, chunk051, chunk052, chunk053, chunk054, chunk055,
  chunk056, chunk057, chunk058, chunk059, chunk060, chunk061, chunk062, chunk063,
  chunk064, chunk065, chunk066, chunk067, chunk068, chunk069, chunk070, chunk071,
  chunk072, chunk073, chunk074, chunk075, chunk076, chunk077, chunk078, chunk079,
  chunk080, chunk081, chunk082, chunk083, chunk084, chunk085, chunk086, chunk087,
  chunk088, chunk089, chunk090, chunk091, chunk092, chunk093, chunk094, chunk095,
  chunk096, chunk097, chunk098, chunk099, chunk100, chunk101, chunk102, chunk103,
  chunk104, chunk105, chunk106, chunk107, chunk108, chunk109, chunk110, chunk111,
  chunk112, chunk113, chunk114, chunk115, chunk116, chunk117, chunk118, chunk119,
  chunk120, chunk121, chunk122, chunk123, chunk124, chunk125, chunk126, chunk127,
  chunk128, chunk129, chunk130, chunk131, chunk132, chunk133, chunk134, chunk135,
  chunk136, chunk137, chunk138, chunk139, chunk140, chunk141, chunk142, chunk143,
  chunk144, chunk145, chunk146, chunk147, chunk148, chunk149, chunk150, chunk151,
  chunk152, chunk153, chunk154, chunk155, chunk156, chunk157, chunk158, chunk159,
  chunk160, chunk161, chunk162, chunk163, chunk164, chunk165, chunk166, chunk167,
  chunk168, chunk169, chunk170, chunk171, chunk172, chunk173, chunk174, chunk175,
  chunk176, chunk177, chunk178, chunk179, chunk180, chunk181, chunk182, chunk183,
  chunk184, chunk185, chunk186, chunk187, chunk188, chunk189, chunk190, chunk191,
  chunk192, chunk193, chunk194, chunk195, chunk196, chunk197, chunk198, chunk199,
  chunk200, chunk201, chunk202, chunk203, chunk204, chunk205, chunk206, chunk207,
  chunk208, chunk209, chunk210, chunk211, chunk212, chunk213, chunk214, chunk215,
  chunk216, chunk217, chunk218, chunk219, chunk220, chunk221, chunk222, chunk223,
  chunk224, chunk225, chunk226, chunk227, chunk228, chunk229, chunk230, chunk231,
  chunk232, chunk233, chunk234, chunk235, chunk236, chunk237, chunk238, chunk239,
  chunk240, chunk241, chunk242, chunk243, chunk244]

theorem witnessPieces : witness = pieces.flatMap PackedTree.word := by
  simp only [witness, literalTree, pieces, PackedTree.word_join, List.flatMap_cons,
    List.flatMap_nil, List.append_nil, List.append_assoc]

theorem pieceCounts : pieces.map PackedTree.count = List.replicate 244 512 ++ [346] := by
  rfl

theorem prefixLength (k : Nat) (hk : k ≤ 244) :
    ((pieces.take k).flatMap PackedTree.word).length = k * 512 := by
  rw [List.length_flatMap]
  simp only [PackedTree.word_length, List.map_take, pieceCounts]
  rw [List.take_append_of_le_length (by simpa only [List.length_replicate] using hk),
    List.take_replicate, Nat.min_eq_left hk, List.sum_replicate_nat]

/-- At every chunk boundary, the global suffix is exactly the remaining chunk sequence. -/
theorem suffixAt (k : Nat) (hk : k ≤ 244) :
    witness.drop (k * 512) = (pieces.drop k).flatMap PackedTree.word := by
  have split : witness = (pieces.take k).flatMap PackedTree.word ++
      (pieces.drop k).flatMap PackedTree.word := by
    rw [← List.flatMap_append, List.take_append_drop, ← witnessPieces]
  rw [split, List.drop_left' (prefixLength k hk)]

theorem ofBuffer (k : Nat) (hk : k ≤ 244) (a b : PackedTree)
    (position : pieces.drop k = a :: b :: pieces.drop (k + 2))
    (certificate : strictStarts anchor 512 (k*512) (a.word ++ b.word) = true) :
    coveredStarts anchor 512 (k*512) (witness.drop (k*512)) = true := by
  rw [suffixAt k hk, position]
  simp only [List.flatMap_cons, ← List.append_assoc]
  exact coveredStarts_of_strict 512 (k*512) _ _ certificate

/-- Both premises refer to the same global word and to adjacent coordinates. -/
theorem join (i n m : Nat)
    (left : coveredStarts anchor n i (witness.drop i) = true)
    (right : coveredStarts anchor m (i+n) (witness.drop (i+n)) = true) :
    coveredStarts anchor (n+m) i (witness.drop i) = true :=
  coveredStarts_compose anchor n m i _ left (by simpa only [List.drop_drop] using right)

end ZiminF36.Lower
