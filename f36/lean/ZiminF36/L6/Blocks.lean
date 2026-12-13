import ZiminF36.L4.Marks
import Mathlib.Data.List.Chain

/-!
# L6 · a word as a list of run blocks

A block is a letter with a run length (`L4.Block`, the same type that records the internal runs of a
label); `L4.block r = (r.letter, r.size)`. `original w` is the list of blocks of the maximal runs of
`w`; it is `Good` (positive lengths, adjacent letters different) and renders back to `w`
(`original_spec`). Reading the runs of a good block list from any offset recovers the list
(`runs_render`), and the blocks of the reversed word are the reversed blocks (`original_reverse`).

Ported from `ZiminF35/L5/Blocks.lean`. The five-letter `shape` is replaced by the accepted F36
function `L4.block`; the proofs are otherwise unchanged.
-/

namespace ZiminF36.L6
open L3 L4

def render (xs : List Block) : List Letter := xs.flatMap fun b => List.replicate b.2 b.1

def place (p : Nat) : List Block → List Run
  | [] => []
  | b :: bs => ⟨⟨p, b.2⟩, b.1⟩ :: place (p + b.2) bs

def Good (xs : List Block) : Prop := (∀ b ∈ xs, 0 < b.2) ∧ (xs.map Prod.fst).Chain' (· ≠ ·)

theorem block_place (xs : List Block) (p : Nat) : (place p xs).map block = xs := by
  induction xs generalizing p with
  | nil => rfl
  | cons b bs ih => simp [place, block, ih]

theorem tiling_form {p l w rs} (h : Tiling p l w rs) :
    let xs := rs.map block
    Good xs ∧ render xs = w ∧ place p xs = rs ∧ (∀ a ∈ (xs.map Prod.fst).head?, l ≠ some a) := by
  induction h with
  | nil => simp [Good, render, place]
  | @cons r left t rs pos ne rest ih =>
    obtain ⟨⟨hp, hc⟩, hw, hr, hd⟩ := ih
    dsimp only at *
    refine ⟨⟨?_, ?_⟩, ?_, ?_, ?_⟩
    · simpa only [List.map_cons, List.forall_mem_cons] using And.intro pos hp
    · simp only [List.map_cons, List.chain'_cons']
      exact ⟨fun a ha eq => hd a ha (congrArg some eq), hc⟩
    · change r.word ++ render (rs.map block) = _
      rw [hw]
    · change r :: place (r.start + r.size) _ = _
      exact congrArg (List.cons r) hr
    · simpa [block] using ne

private theorem gather_width (p n : Nat) (c : Letter) (rest : List Letter) (t : Nat) :
    gather (⟨⟨p, n⟩, c⟩ : Run) (List.replicate t c ++ rest) = gather ⟨⟨p, n + t⟩, c⟩ rest := by
  induction t generalizing n with
  | zero => simp
  | succ t ih =>
    simpa [List.replicate_succ, gather, Nat.add_assoc, Nat.add_left_comm, Nat.add_comm] using ih (n + 1)

theorem runs_render (xs : List Block) (h : Good xs) (p : Nat) : runsFrom p (render xs) = place p xs := by
  induction xs generalizing p with
  | nil => rfl
  | cons b bs ih =>
    obtain ⟨a, n⟩ := b
    obtain ⟨hp, hc⟩ := h
    have pos := hp (a, n) List.mem_cons_self
    cases n with
    | zero => contradiction
    | succ n =>
      have tail : Good bs := ⟨fun b hb => hp b (List.mem_cons_of_mem _ hb), (List.chain'_cons'.mp hc).2⟩
      change runsFrom p (List.replicate (n + 1) a ++ render bs) = _
      rw [List.replicate_succ, List.cons_append, runsFrom, unitRun, gather_width]
      have ar : 1 + n = n + 1 := by omega
      rw [ar]
      cases bs with
      | nil => rfl
      | cons b bs =>
        obtain ⟨b, k⟩ := b
        have diff : b ≠ a := Ne.symm (List.chain'_cons.mp hc).1
        have pos := tail.1 (b, k) List.mem_cons_self
        cases k with
        | zero => contradiction
        | succ k =>
          have E := ih tail (p + (n + 1))
          change runsFrom _ (List.replicate (k + 1) b ++ _) = _ at E
          rw [List.replicate_succ, List.cons_append, runsFrom] at E
          change gather _ (List.replicate (k + 1) b ++ render bs) = _
          rw [List.replicate_succ, List.cons_append, gather, if_neg diff]
          exact congrArg (List.cons _) E

/-- The blocks of the maximal runs of `w`. -/
def original (w : List Letter) := (runsFrom 0 w).map block

theorem original_spec (w : List Letter) : Good (original w) ∧ render (original w) = w :=
  ⟨(tiling_form (runsFrom_tiling w 0)).1, (tiling_form (runsFrom_tiling w 0)).2.1⟩

theorem render_reverse (xs : List Block) : render xs.reverse = (render xs).reverse := by
  induction xs with
  | nil => rfl
  | cons b bs ih =>
    simpa [render, List.flatMap_append, List.reverse_append] using
      congrArg (· ++ List.replicate b.2 b.1) ih

theorem good_reverse {xs} (h : Good xs) : Good xs.reverse := by
  refine ⟨by simpa using h.1, ?_⟩
  rw [List.map_reverse, List.chain'_reverse]
  exact h.2.imp (fun _ _ hn => Ne.symm hn)

/-- The runs of the reversed word are the reversed runs. -/
theorem original_reverse (w : List Letter) : original w.reverse = (original w).reverse := by
  obtain ⟨h, hw⟩ := original_spec w
  have E := runs_render _ (good_reverse h) 0
  rw [render_reverse, hw] at E
  exact (congrArg (List.map block) E).trans (block_place _ _)

end ZiminF36.L6
