import ZiminF38.L6.Final

/-! # L7 · one copy of each ordered width profile per ordered choice of seven letters -/
namespace ZiminF38.L7
open L3 L4 L5 L6

abbrev Names := Fin 7 ↪ Letter
abbrev Profile := Fin 6 → Bool

/-- Zero extension is irrelevant to the code, which only reads the first six entries. -/
def lengths (p : Profile) (j : Nat) : Int :=
  if h : j < 6 then (lengthOf (p ⟨j,h⟩) : Int) else 0

theorem lengths_valid (p : Profile) : Valid 6 (lengths p) := by
  intro j hj
  rw [lengths, dif_pos hj]
  cases p ⟨j,hj⟩ <;> decide

def bits (v : Fin 64) (j : Fin 6) : Bool := decide (L6.decode v.val j.val = 2)

theorem lengths_bits (v : Fin 64) (j : Nat) (hj : j < 6) :
    lengths (bits v) j = L6.decode v.val j := by
  rw [lengths, dif_pos hj]
  have h := decode_valid v.val j hj
  by_cases e : L6.decode v.val j = 2
  · simp [bits, e, lengthOf]
  · have eq : L6.decode v.val j = 1 := by omega
    simp [bits, eq, lengthOf]

def index (p : Profile) : Fin 64 := ⟨code (lengths p), code_lt (lengths_valid p)⟩

theorem index_bits (v : Fin 64) : index (bits v) = v :=
  Fin.ext ((code_congr (lengths_bits v)).trans (code_decode v.val v.isLt))

theorem bits_index (p : Profile) : bits (index p) = p := by
  funext j
  have e := decode_code (lengths_valid p) j.val j.isLt
  change decide (L6.decode (code (lengths p)) j.val = 2) = p j
  rw [e, lengths, dif_pos j.isLt]
  simp only [Fin.eta]
  cases p j <;> decide

def profileEquiv : Profile ≃ Fin 64 := ⟨index, bits, bits_index, index_bits⟩

/-- The L5 embedding maps onto the entire legal space, including unused marks. -/
noncomputable def legalEquiv (r : Nat) : Space r ≃ ↥(marks r) :=
  Equiv.ofBijective
    (fun x => ⟨toMark x, Finset.mem_map.mpr ⟨x, Finset.mem_univ _, rfl⟩⟩)
    (by
      constructor
      · intro x y h
        exact toMark_injective r (congrArg Subtype.val h)
      · rintro ⟨m, hm⟩
        obtain ⟨x, _, e⟩ := Finset.mem_map.mp hm
        exact ⟨x, Subtype.ext e⟩)

noncomputable def labelEquiv : Names × Fin 64 ≃ ↥(marks 6) :=
  (Equiv.prodCongr (Equiv.refl Names) profileEquiv.symm).trans (legalEquiv 6)

theorem label_value (a : Names) (v : Fin 64) :
    (labelEquiv (a,v)).val = toMark (r := 6) (a,bits v) := rfl

theorem label_width (a : Names) (v : Fin 64) (j : Nat) (hj : j < 6) :
    width (labelEquiv (a,v)).val j = L6.decode v.val j := by
  rw [label_value]
  exact (width_toMark (r := 6) (a,bits v) ⟨j,hj⟩).trans
    (by simpa only [lengths, dif_pos hj] using lengths_bits v j hj)

theorem label_code (a : Names) (v : Fin 64) :
    code (width (labelEquiv (a,v)).val) = v.val :=
  (code_congr (label_width a v)).trans (code_decode v.val v.isLt)

theorem names_card : Fintype.card Names = 40320 := by
  rw [Fintype.card_embedding_eq, Fintype.card_fin, Fintype.card_fin]
  decide

theorem labels_card : (marks 6).card = 40320 * 64 := card_marks_six

end ZiminF38.L7
