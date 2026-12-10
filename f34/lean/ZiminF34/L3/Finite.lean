import ZiminF34.L3.Marks

namespace ZiminF34.L3
open L2

set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem finite_budgets :
    (marks 1).card = 24 ∧ (marks 2).card = 96 ∧ (marks 3).card = 192 ∧
    triples.card = 8 ∧ orders.card = 6 ∧ (∑ m ∈ marks 1, beta m) = 132 ∧
    (∀ τ ∈ triples, (classMarks 2 τ).card = 12 ∧ (∑ m ∈ classMarks 2 τ, wt m) = 132) ∧
    (∀ σ ∈ orders, (classMarks 3 σ).card = 32) ∧ (∑ m ∈ marks 3, 2 * middleWidth m) = 576 := by
  decide +kernel

end ZiminF34.L3
