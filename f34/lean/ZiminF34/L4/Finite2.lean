import ZiminF34.L4.Catalogue

namespace ZiminF34.L4

set_option maxRecDepth 100000
set_option maxHeartbeats 32000000

theorem root_2_false_false : verify 9 ⟨2,false,false,[]⟩ = true := by
  apply verify_node (by decide +kernel) <;>
    apply verify_node (by decide +kernel) <;>
    apply verify_node (by decide +kernel) <;> decide +kernel

theorem root_2_false_true : verify 9 ⟨2,false,true,[]⟩ = true := by
  apply verify_node (by decide +kernel) <;>
    apply verify_node (by decide +kernel) <;>
    apply verify_node (by decide +kernel) <;> decide +kernel

theorem root_2_true_false : verify 9 ⟨2,true,false,[]⟩ = true := by
  apply verify_node (by decide +kernel) <;>
    apply verify_node (by decide +kernel) <;>
    apply verify_node (by decide +kernel) <;> decide +kernel

theorem root_2_true_true : verify 9 ⟨2,true,true,[]⟩ = true := by
  apply verify_node (by decide +kernel) <;>
    apply verify_node (by decide +kernel) <;>
    apply verify_node (by decide +kernel) <;> decide +kernel

end ZiminF34.L4
