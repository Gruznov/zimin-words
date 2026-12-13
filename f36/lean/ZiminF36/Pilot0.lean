import ZiminF36.Spelling
import ZiminF36.Context
import ZiminF36.Anchors

namespace ZiminF36

set_option maxRecDepth 8192

private theorem buffered0 : strictStarts anchor 512 0 (chunk000.word ++ chunk001.word) = true := by
  decide +kernel

theorem pilot0 : coveredStarts anchor 512 0 (witness.drop 0) = true := by
  obtain ⟨rest, pos⟩ := witness_drop_000
  rw [pos, ← List.append_assoc]
  exact coveredStarts_of_strict 512 0 _ rest buffered0

end ZiminF36
