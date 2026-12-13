import ZiminF36.Spelling
import ZiminF36.Context
import ZiminF36.Anchors

namespace ZiminF36

set_option maxRecDepth 8192

private theorem terminal : coveredStarts anchor 346 124928 chunk244.word = true := by
  decide +kernel

theorem pilot244 : coveredStarts anchor 346 124928 (witness.drop 124928) = true := by
  rw [witness_drop_244]
  exact terminal

end ZiminF36
