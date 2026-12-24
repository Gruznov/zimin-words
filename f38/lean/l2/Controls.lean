import ZiminF38.L2.Leg
import ZiminF38.L2.Data.B0000
import ZiminF38.L2.Data.B0163

/-! Regression tests on the actual first two primary pages and the first
extra cycle. These examples are separate from the closed theorem. -/
namespace ZiminF38.L2.Tests
open Pilot Bridge
set_option maxHeartbeats 0
set_option maxRecDepth 8192

example : link true 16 v0000 1734095376 1757279258 13608 = true ∧
    link true 16 v0001 1757279258 2800826445 12824 = true ∧
    link false 8 v1965 4275878552 4275878552 240 = true := by decide +kernel

-- Same letters, incorrect multiplicity at the first interior junction.
example : link true 16 (v0000 ^^^ (8 <<< (152+24))) 1734095376 1757279258 13608 = false ∧
    link true 16 v0000 1734095376 (1757279258 ^^^ 8) 13608 = false := by decide +kernel

-- The wrong page order, off-by-one weight, incorrect mode and an open loop.
example : link true 16 v0001 1734095376 2800826445 12824 = false ∧
    link true 16 v0000 1734095376 1757279258 13609 = false ∧
    link true 8 v1965 4275878552 4275878552 (56*240) = false ∧
    link false 8 v1965 4275878552 4275878553 240 = false := by decide +kernel

-- Several rows share the suffix. Cutting it to 152 bits changes the
-- first entry as a Nat and preserves its decoded source.
example : v0000 ≠ v0000 % 2^152 ∧
    src v0000 = src (v0000 % 2^152) ∧
    Packed.clean (Packed.join o0000 o0000) = false ∧
    Packed.clean (Packed.join o1965 o1965) = false := by decide +kernel

end ZiminF38.L2.Tests
