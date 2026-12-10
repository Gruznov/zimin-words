import ZiminF34.L4.Catalogue

namespace ZiminF34.L4

set_option maxRecDepth 100000
set_option maxHeartbeats 32000000

theorem root_1_false_false : verify 9 ⟨1,false,false,[]⟩ = true := by
  apply verify_node (by decide +kernel) <;>
    apply verify_node (by decide +kernel) <;>
    apply verify_node (by decide +kernel) <;> decide +kernel

theorem root_1_false_true : verify 9 ⟨1,false,true,[]⟩ = true := by
  apply verify_node (by decide +kernel) <;>
    apply verify_node (by decide +kernel) <;>
    apply verify_node (by decide +kernel) <;> decide +kernel

theorem root_1_true_false : verify 9 ⟨1,true,false,[]⟩ = true := by
  apply verify_node (by decide +kernel) <;>
    apply verify_node (by decide +kernel) <;>
    apply verify_node (by decide +kernel) <;> decide +kernel

theorem root_1_true_true : verify 9 ⟨1,true,true,[]⟩ = true := by
  apply verify_node (by decide +kernel) <;>
    apply verify_node (by decide +kernel) <;>
    apply verify_node (by decide +kernel) <;> decide +kernel

end ZiminF34.L4
