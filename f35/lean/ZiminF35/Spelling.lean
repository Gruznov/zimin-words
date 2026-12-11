import ZiminF35.Data

namespace ZiminF35

set_option maxRecDepth 100000 in
theorem witness_spelling : witness.map encodeLetter = source.toList := by decide +kernel

set_option maxRecDepth 100000 in
theorem witness_length : witness.length = 10630 := by decide +kernel

end ZiminF35
