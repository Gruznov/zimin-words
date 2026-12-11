import ZiminF35.L2.Cover

namespace ZiminF35.L2

def full : Mask := 4294967295

set_option maxRecDepth 8192 in
theorem reject_four : rejects 32 full 4 8 = true := by decide +kernel

set_option maxRecDepth 8192 in
theorem reject_zero : rejects 32 full 0 12 = true := by decide +kernel

end ZiminF35.L2
