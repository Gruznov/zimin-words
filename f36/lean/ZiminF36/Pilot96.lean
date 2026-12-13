import ZiminF36.Spelling
import ZiminF36.Context
import ZiminF36.Anchors

namespace ZiminF36

set_option maxRecDepth 8192

private theorem buffered96 : strictStarts anchor 512 49152 (chunk096.word ++ chunk097.word) = true := by
  decide +kernel

theorem pilot96 : coveredStarts anchor 512 49152 (witness.drop 49152) = true := by
  obtain ⟨rest, pos⟩ := witness_drop_096
  rw [pos, ← List.append_assoc]
  exact coveredStarts_of_strict 512 49152 _ rest buffered96

end ZiminF36
