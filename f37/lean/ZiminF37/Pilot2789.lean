import ZiminF37.Spelling
import ZiminF37.Context
import ZiminF37.Anchors

namespace ZiminF37

set_option maxRecDepth 8192

private theorem buffered2789 : strictStarts anchor 512 1427968 (chunk2789.word ++ chunk2790.word) = true := by
  decide +kernel

theorem pilot2789 : coveredStarts anchor 512 1427968 (witness.drop 1427968) = true := by
  obtain ⟨rest, pos⟩ := witness_drop_2789
  rw [pos, ← List.append_assoc]
  exact coveredStarts_of_strict 512 1427968 _ rest buffered2789

end ZiminF37
