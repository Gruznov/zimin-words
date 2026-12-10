import ZiminF34.L5.Certified
import ZiminF34.CheckFree

open ZiminF34 ZiminF34.L2 ZiminF34.L3 ZiminF34.L5
set_option maxRecDepth 100000
set_option maxHeartbeats 6000000

private def order4 : List Letter := [0,1,2,3]
private def k (g h : Nat) : ChainId := ⟨0,3,g,h⟩

example : shortEnds [] = ∅ ∧ E [] = 0 ∧ deficit [] order4 = 4 ∧
    orderLoss [] order4 = 96 := by decide +kernel
example : shortEnds [0,1,2,0] = ∅ := by decide +kernel

-- The earliest cycling index is 4; the entry slack and terminal resource differ.
example : shortEnds [0,1,2,3,0] = {((k 4 4),.entry),((k 4 4),.exit)} ∧
    destination [0,1,2,3,0] (k 4 4,.entry) = .inl (.slack 0 2) ∧
    destination [0,1,2,3,0] (k 4 4,.exit) = .inl (.terminal 0) := by decide +kernel

example : destination [2,0,1,2,3,0] (k 5 5,.entry) = .inr (⟨0,2,3,3⟩,.exit) ∧
    receiver [2,0,1,2,3,0] (k 5 5,.entry) = some [0,1,2] ∧
    hostAt order4 1 = [0,1,2] := by decide +kernel
example : destination [0,1,2,3,0,2] (k 4 4,.exit) = .inr (⟨0,2,5,5⟩,.entry) ∧
    receiver [0,1,2,3,0,2] (k 4 4,.exit) = some [0,2,3] ∧
    hostAt order4 3 = [0,2,3] := by decide +kernel
example : destination [0,3,2,1,0,2] (k 4 4,.exit) = .inr (⟨0,2,5,5⟩,.entry) ∧
    receiver [0,3,2,1,0,2] (k 4 4,.exit) = some [0,2,1] := by decide +kernel
example : destination [0,1,2,3,0,3] (k 4 4,.exit) = .inl (.one ⟨0,1,5,5⟩) ∧
    deltaOne [0,1,2,3,0,3] ⟨0,1,5,5⟩ = 1 := by decide +kernel

private def seven : List Letter := [0,1,2,3,0,1,2,3,0,1,2]
example : Free 3 seven := free_of_checkFree (by decide +kernel)
example : endLetter seven (k 4 10,.entry) = 1 ∧ endLetter seven (k 4 10,.exit) = 1 ∧
    s seven order4 1 = 2 ∧ min 2 (s seven order4 1) = 2 := by decide +kernel

-- All coordinates below are the real zero-based indices in the cut and scan.
private def errata : List Letter := [0,1,1,2,3,0,1,2,3,0,1,1,2]
private def dmark : Mark := ⟨3,[(0,1),(1,1),(2,1)]⟩
private def bmark : Mark := ⟨1,[(2,1),(3,1),(0,1)]⟩
example : Free 3 errata := free_of_checkFree (by decide +kernel)
example : chains errata 3 = {k 4 10} ∧ endWidth errata (k 4 10,.entry) = 2 ∧
    endWidth errata (k 4 10,.exit) = 2 ∧ bmark ∈ used errata (k 4 10) ∧
    count errata bmark = 2 := by decide +kernel
example : count errata dmark = 1 ∧ middleWidth dmark = 1 ∧
    dmark ∈ used errata (k 4 10) ∧ endWidth errata (k 4 10,.entry) ≠ 1 ∧
    endWidth errata (k 4 10,.exit) ≠ 1 := by decide +kernel
example : min 2 (s seven order4 1 + 1) = 2 := by decide +kernel

private def twice : List Letter := [0,1,2,3,0,1,2,3,0,1,2,3]
example : Free 3 twice := free_of_checkFree (by decide +kernel)
example : (used twice (k 4 11)).card = 4 ∧
    (∀ m ∈ used twice (k 4 11), count twice m = 2) ∧
    endWidth twice (k 4 11,.entry) = 1 ∧ endWidth twice (k 4 11,.exit) = 1 := by decide +kernel

-- Repeating the same order across the cut gives an explicit Z3 instance.
example : Contains 3 ([0,1,2,3,0,0,0,1,2,3,0] : List Letter) := by
  refine ⟨_,⟨[0,1,2,3,0],[0],⟨[0],[1,2,3],by exact List.cons_ne_nil _ _,by decide,rfl⟩,by decide,rfl⟩,[],[],rfl⟩

private def splitWord : List Letter := [0,1,2,3,0,0,0,3,2,1,0]
example : (⟨0,3,4,4⟩ : ChainId) ∈ chains splitWord 3 ∧
    (⟨1,3,4,4⟩ : ChainId) ∈ chains splitWord 3 ∧
    destination splitWord (⟨0,3,4,4⟩,.entry) ≠ destination splitWord (⟨1,3,4,4⟩,.entry) := by decide +kernel
example : (∀ c : Letter, blockFun twice (k 4 11) 0 c = false) ∧
    (∀ i : Fin 4, markAt twice (k 4 11) i.val =
      some (orderMark order4 (letter twice (k 4 11) i.val) (fun _ => false))) := by decide +kernel
example : parity (fun _ => false) = false ∧ parity (fun c => c == 0) = true := by decide +kernel
example : ¬ Doubled errata (k 4 10) := by
  intro h
  have two := h dmark (by decide +kernel)
  have one : count errata dmark = 1 := by decide +kernel
  omega
example : ¬ Singleton errata order4 dmark := by
  intro h
  let m : Mark := ⟨0,[(1,2),(2,1),(3,1)]⟩
  have two := h.2.2 m (by decide +kernel) (by decide +kernel)
  have one : count errata m = 1 := by decide +kernel
  omega

example {w σ} (hw : Free 3 w) (ho : σ ∈ orders) (hd : orderLoss w σ = 0) :
    2 ≤ s w σ 0 ∧ 2 ≤ s w σ 1 := ⟨zero_pair hw ho hd 0,zero_pair hw ho hd 1⟩
example {w σ m K a} (hw : Free 3 w) (ho : σ ∈ orders)
    (hs : Singleton w σ m) (hk : K ∈ orderChains w σ)
    (ha : a ∈ members w K) (em : key a = m) (one : middleWidth m = 1) :
    endWidth w (K,.entry) = 1 ∧ endWidth w (K,.exit) = 1 ∧ (K,Side.entry) ≠ (K,Side.exit) := by
  have h := singleton_geometry hw ho hs hk ha em
  exact ⟨by omega,by omega,by simp⟩

-- Two complete blocks fix the marked letters b,c.  The other two widths
-- differ between the blocks, which excludes a spurious four-letter invariant.
private def twoBlocks : List Letter :=
  [0,1,2,3,0,1,2,3,0,1,2,3,3,0,0,1,2,3,3,0,0,1,2,3]
example : Free 3 twoBlocks := free_of_checkFree (by decide +kernel)
example : chains twoBlocks 3 = {k 4 19} ∧
    (∀ m ∈ used twoBlocks (k 4 19), count twoBlocks m = 2) ∧
    blockFun twoBlocks (k 4 19) 0 0 = false ∧ blockFun twoBlocks (k 4 19) 1 0 = true ∧
    blockFun twoBlocks (k 4 19) 0 3 = false ∧ blockFun twoBlocks (k 4 19) 1 3 = true ∧
    blockFun twoBlocks (k 4 19) 0 1 = blockFun twoBlocks (k 4 19) 1 1 ∧
    blockFun twoBlocks (k 4 19) 0 2 = blockFun twoBlocks (k 4 19) 1 2 := by decide +kernel

example : Free 3 splitWord := free_of_checkFree (by decide +kernel)
example : Free 3 ([2,0,1,2,3,0] : List Letter) := free_of_checkFree (by decide +kernel)
example : Free 3 ([0,1,2,3,0,2] : List Letter) := free_of_checkFree (by decide +kernel)
example : Free 3 ([0,1,2,3,0,3] : List Letter) := free_of_checkFree (by decide +kernel)
example : possibleHosts order4 0 = {[1,2,3],[0,1,3]} ∧
    possibleHosts order4 1 = {[0,2,3],[0,1,2]} := by decide +kernel

-- Wrong receiving side, wrong deleted letter, and a cube coloring changed at one vertex.
example : destination [2,0,1,2,3,0] (k 5 5,.entry) ≠ .inr (⟨0,2,3,3⟩,.entry) ∧
    hostAt order4 1 ≠ cycle (order4.erase 1) := by decide +kernel
private def damaged (f : WidthFn) : Bool := parity f && !(decide (f = fun c => c == 0))
example : damaged (fun _ => false) = damaged (flip (fun _ => false) 0) := by decide +kernel
example : (∀ c : Letter, blockFun twice (k 4 11) 0 c = false) ∧
    markAt twice (k 4 11) 0 ≠ markAt twice (k 4 11) 3 := by decide +kernel
