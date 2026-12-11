import ZiminF35.L4.Marks

namespace ZiminF35.L4
open L3

set_option maxRecDepth 100000
set_option maxHeartbeats 8000000

theorem finite_one : (∑ m ∈ marks 1, beta m) = 300 := by decide +kernel
theorem finite_two : (∑ m ∈ marks 2, betaTwo m) = 1200 := by decide +kernel
theorem finite_four : (∑ m ∈ marks 4, 2 * middleWidth m) = 5760 := by decide +kernel
theorem order_card : orders.card = 30 := by decide +kernel

end ZiminF35.L4
