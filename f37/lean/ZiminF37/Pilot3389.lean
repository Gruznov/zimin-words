import ZiminF37.Spelling
import ZiminF37.Context
import ZiminF37.Anchors

namespace ZiminF37

set_option maxRecDepth 8192

private theorem terminal : coveredStarts anchor 524 1735168 chunk3389.word = true := by
  decide +kernel

theorem pilot3389 : coveredStarts anchor 524 1735168 (witness.drop 1735168) = true := by
  rw [witness_drop_3389]
  exact terminal

end ZiminF37
