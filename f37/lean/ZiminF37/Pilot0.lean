import ZiminF37.Spelling
import ZiminF37.Context
import ZiminF37.Anchors

namespace ZiminF37

set_option maxRecDepth 8192

private theorem buffered0 : strictStarts anchor 512 0 (chunk0000.word ++ chunk0001.word) = true := by
  decide +kernel

theorem pilot0 : coveredStarts anchor 512 0 (witness.drop 0) = true := by
  obtain ⟨rest, pos⟩ := witness_drop_0000
  rw [pos, ← List.append_assoc]
  exact coveredStarts_of_strict 512 0 _ rest buffered0

end ZiminF37
