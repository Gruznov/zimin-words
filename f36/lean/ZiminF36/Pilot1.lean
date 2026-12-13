import ZiminF36.Spelling
import ZiminF36.Context
import ZiminF36.Anchors

namespace ZiminF36

set_option maxRecDepth 8192

private theorem buffered1 : strictStarts anchor 512 512 (chunk001.word ++ chunk002.word) = true := by
  decide +kernel

theorem pilot1 : coveredStarts anchor 512 512 (witness.drop 512) = true := by
  obtain ⟨rest, pos⟩ := witness_drop_001
  rw [pos, ← List.append_assoc]
  exact coveredStarts_of_strict 512 512 _ rest buffered1

end ZiminF36
