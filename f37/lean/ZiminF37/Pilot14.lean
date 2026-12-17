import ZiminF37.Spelling
import ZiminF37.Context
import ZiminF37.Anchors

namespace ZiminF37

set_option maxRecDepth 8192

private theorem buffered14 : strictStarts anchor 512 7168 (chunk0014.word ++ chunk0015.word) = true := by
  decide +kernel

theorem pilot14 : coveredStarts anchor 512 7168 (witness.drop 7168) = true := by
  obtain ⟨rest, pos⟩ := witness_drop_0014
  rw [pos, ← List.append_assoc]
  exact coveredStarts_of_strict 512 7168 _ rest buffered14

end ZiminF37
