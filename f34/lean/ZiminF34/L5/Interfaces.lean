import ZiminF34.L5.Opposite
import ZiminF34.L5.Partitions
import ZiminF34.L5.Local

namespace ZiminF34.L5
open L2 L3

def pairLetters (σ : List Letter) (p : Fin 2) := Finset.univ.filter (fun c : Letter => pairOf σ c = p)
def possibleHosts (σ : List Letter) (p : Fin 2) := (pairLetters σ p).image (hostAt σ)

theorem opposite_pairs : ∀ σ ∈ orders, ∀ p : Fin 2, (pairLetters σ p).card = 2 ∧
    (possibleHosts σ p).card = 2 ∧
    (∀ c ∈ pairLetters σ p, opposite σ c ∈ pairLetters σ p ∧ opposite σ c ≠ c) ∧
    possibleHosts σ p ⊆ triples := by decide +kernel

theorem host_on_pair {w σ p a t} (hw : Free 3 w) (ha : a ∈ pairEnds w σ p)
    (h : destination w a = .inr t) : chainOrder w t.1 ∈ possibleHosts σ p := by
  obtain ⟨actual,ord,pair⟩ := Finset.mem_filter.mp ha
  have addr := (host_address hw actual h).1
  rw [ord] at addr
  exact Finset.mem_image.mpr ⟨endLetter w a,Finset.mem_filter.mpr ⟨Finset.mem_univ _,pair⟩,addr.symm⟩

theorem exact_matching {w k} (hw : Free 3 w) (hk : k ∈ chains w 3) (hd : Doubled w k)
    {i j : Nat} (hi : i < j) (hj : j < L4.nReturns k) :
    markAt w k i = markAt w k j ↔
      ∃ b < L4.nReturns k / 8, ∃ r < 4, i = 8*b+r ∧ j = 8*b+r+4 := by
  constructor
  · intro eq
    have gap := mark_spacing hw hk (by omega) hj hi eq
    let b := i/8
    let r := i%4
    have hr : r < 4 := Nat.mod_lt _ (by decide)
    obtain ⟨B,hB⟩ := eight_dvd hw hk hd
    have hb : b < L4.nReturns k/8 := by dsimp [b]; omega
    obtain ⟨_,mate⟩ := physical_pairs hw hk hd hr b (by omega)
    rcases (show i=8*b+r ∨ i=8*b+r+4 by dsimp [b,r]; omega) with e|e
    · exact ⟨b,hb,r,hr,e,by omega⟩
    · rw [← e] at mate
      have impossible := mark_spacing hw hk (i := 8*b+r) (by omega) hj (by omega) (mate.trans eq)
      omega
  · rintro ⟨b,hb,r,hr,rfl,rfl⟩
    exact (physical_pairs hw hk hd hr b (by omega)).2

end ZiminF34.L5

namespace ZiminF34.L5
open L2 L3

theorem block_functions_injective {w σ k l b d} (hw : Free 3 w) (hd : orderLoss w σ = 0)
    (hk : k ∈ orderChains w σ) (hl : l ∈ orderChains w σ)
    (hb : b < L4.nReturns k / 8) (hD : d < L4.nReturns l / 8)
    (eq : blockFun w k b = blockFun w l d) : k = l ∧ b = d := by
  have K := (Finset.mem_filter.mp hk).1
  have L := (Finset.mem_filter.mp hl).1
  obtain ⟨r,hr,rc⟩ := phase_exists K 0
  obtain ⟨u,hu,uc⟩ := phase_exists L 0
  have a := block_mark hw K (zero_chain_doubled hw hd hk) hb hr
  have z := block_mark hw L (zero_chain_doubled hw hd hl) hD hu
  rw [rc,(Finset.mem_filter.mp hk).2,eq] at a
  rw [uc,(Finset.mem_filter.mp hl).2] at z
  exact blocks_unique hw K L hb hD hr hu (a.trans z.symm)

end ZiminF34.L5
