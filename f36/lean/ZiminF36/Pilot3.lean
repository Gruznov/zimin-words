import ZiminF36.Spelling
import ZiminF36.Context
import ZiminF36.Anchors

namespace ZiminF36

set_option maxRecDepth 8192

private theorem buffered3 : strictStarts anchor 512 1536 (chunk003.word ++ chunk004.word) = true := by
  decide +kernel

theorem pilot3 : coveredStarts anchor 512 1536 (witness.drop 1536) = true := by
  obtain ⟨rest, pos⟩ := witness_drop_003
  rw [pos, ← List.append_assoc]
  exact coveredStarts_of_strict 512 1536 _ rest buffered3

end ZiminF36
