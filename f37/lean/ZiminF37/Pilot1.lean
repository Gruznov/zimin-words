import ZiminF37.Spelling
import ZiminF37.Context
import ZiminF37.Anchors

namespace ZiminF37

set_option maxRecDepth 8192

private theorem buffered1 : strictStarts anchor 512 512 (chunk0001.word ++ chunk0002.word) = true := by
  decide +kernel

theorem pilot1 : coveredStarts anchor 512 512 (witness.drop 512) = true := by
  obtain ⟨rest, pos⟩ := witness_drop_0001
  rw [pos, ← List.append_assoc]
  exact coveredStarts_of_strict 512 512 _ rest buffered1

end ZiminF37
