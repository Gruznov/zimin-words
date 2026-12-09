import ZiminF33.Certificate.Indexed
import ZiminF33.Certificate.Catalogue

/-!
# The ternary certificate and its row checker

`cert` is the indexed certificate stored in `Data.lean`. `checkRow j` computes with natural numbers and
short lists; `rowValid_of_checkRow` proves that it implies `cert.RowValid j`, that is, equality of the
complete next states, with every window and age, and the local inequality for the set that `step`
opens. `opened_eq` identifies that set with the one the checker uses.
-/

namespace ZiminF33.Cert

/-! ### Reading the numbers -/

/-- Page `k` of a tree of depth `d`. -/
def Pages.get : Pages → ℕ → ℕ → ℕ
  | .page n, _, _ => n
  | .split l r, d, k => bif (k >>> (d - 1)) % 2 == 0 then l.get (d - 1) k else r.get (d - 1) k

/-- The number of row `j`. -/
def rowCode (j : ℕ) : ℕ := bits (table.get 5 (j / 256)) (112 * (j % 256)) 112

def suffixCode (r : ℕ) : ℕ := r % 1024
def pot (r : ℕ) : ℕ := bits r 10 3
def nextRow (r x : ℕ) : ℕ := bits r (13 + 13 * x) 13

/-- Open windows: the number of the word and the age. -/
abbrev Windows := List (ℕ × ℕ)

def unpack : ℕ → ℕ → Windows
  | 0, _ => []
  | k + 1, n => bif n % 1024 == 0 then [] else (n % 1024 / 16, n % 16) :: unpack k (n / 1024)

def windows (r : ℕ) : Windows := unpack 6 (r >>> 52)

/-- The automaton state a row number stands for. -/
def rowState (r : ℕ) : State M :=
  ⟨decodeSuffix 5 (suffixCode r), fun i => (windows r).lookup i.val⟩

/-- The certificate. -/
def cert : IndexedCertificate M (Fin 6397) where
  source := 0
  decode j := rowState (rowCode j)
  next j x := Fin.ofNat' 6397 (nextRow (rowCode j) x)
  potential j := pot (rowCode j)
  weight := weight

/-! ### One step on lists of windows -/

/-- No word has two entries. -/
def noRepeat : Windows → Bool
  | [] => true
  | p :: t => (t.lookup p.1).isNone && noRepeat t

/-- The windows that were open, after a step at which the word `e` ends. -/
def aged (e : ℕ) (ws : Windows) : Windows :=
  ws.filterMap fun p => (windowStep (cubeOf p.1) (e == p.1) (lengthOf p.1) (some p.2)).map (p.1, ·)

def insert (k a : ℕ) : Windows → Windows
  | [] => [(k, a)]
  | p :: t => bif k.blt p.1 then (k, a) :: p :: t else p :: insert k a t

/-- Does this step open the word `e`? -/
def opens (e : ℕ) (ws : Windows) : Bool := e.blt 39 && (ws.lookup e).isNone

def moved (e : ℕ) (ws : Windows) : Windows :=
  bif opens e ws then insert e (lengthOf e - 1) (aged e ws) else aged e ws

theorem lookup_aged {ws : Windows} (h : noRepeat ws = true) (e i : ℕ) :
    (aged e ws).lookup i =
      (ws.lookup i).bind fun a => windowStep (cubeOf i) (e == i) (lengthOf i) (some a) := by
  induction ws with
  | nil => rfl
  | cons p t ih =>
    simp only [noRepeat, Bool.and_eq_true, Option.isNone_iff_eq_none] at h
    have ih := ih h.2
    obtain ⟨k, a⟩ := p
    simp only [aged] at ih ⊢
    rw [List.filterMap_cons]
    by_cases hi : i = k
    · subst hi
      cases hw : windowStep (cubeOf i) (e == i) (lengthOf i) (some a) with
      | none => simpa [List.lookup_cons, hw, h.1] using ih
      | some b => simp [List.lookup_cons, hw]
    · have hi' : (i == k) = false := by simpa using hi
      cases hw : windowStep (cubeOf k) (e == k) (lengthOf k) (some a) <;>
        simpa [List.lookup_cons, hi', hw] using ih

theorem lookup_insert {ws : Windows} {k : ℕ} (h : ws.lookup k = none) (a i : ℕ) :
    (insert k a ws).lookup i = if i = k then some a else ws.lookup i := by
  induction ws with
  | nil =>
    rw [insert, List.lookup_cons]
    by_cases hi : i = k
    · simp [hi]
    · rw [if_neg hi, show (i == k) = false by simpa using hi]
  | cons p t ih =>
    obtain ⟨j, b⟩ := p
    rw [List.lookup_cons] at h
    have hk : (k == j) = false := by
      cases hk : k == j with
      | false => rfl
      | true => rw [hk] at h; cases h
    rw [hk] at h
    have ih := ih h
    cases hb : k.blt j <;> simp only [insert, hb, cond_true, cond_false, List.lookup_cons, ih]
    · by_cases hi : i = k
      · simp [hi, hk]
      · simp [hi]
    · by_cases hi : i = k
      · simp [hi]
      · have : (i == k) = false := by simpa using hi
        simp [hi, this]

/-- The list operation is the rule of Definition 3.2 for every word. -/
theorem lookup_moved {ws : Windows} (h : noRepeat ws = true) (e : ℕ) {i : ℕ} (hi : i < 39) :
    (moved e ws).lookup i = windowStep (cubeOf i) (e == i) (lengthOf i) (ws.lookup i) := by
  have ha := lookup_aged h e i
  cases ho : opens e ws with
  | true =>
    simp only [opens, Bool.and_eq_true, Option.isNone_iff_eq_none] at ho
    have hn : (aged e ws).lookup e = none := by rw [lookup_aged h, ho.2]; rfl
    simp only [moved, opens, ho.1, ho.2, Option.isNone_none, Bool.and_self, cond_true]
    rw [lookup_insert hn]
    by_cases hie : i = e
    · subst hie
      simp [ho.2, windowStep]
    · rw [if_neg hie, ha]
      cases hw : ws.lookup i with
      | none => simp [windowStep, show e ≠ i from fun h => hie h.symm]
      | some a => rfl
  | false =>
    simp only [moved, ho, cond_false]
    rw [ha]
    cases hw : ws.lookup i with
    | none =>
      have : e ≠ i := by
        rintro rfl
        have : e.blt 39 = true := by rw [Nat.blt_eq]; exact hi
        simp [opens, hw, this] at ho
      simp [windowStep, this]
    | some a => rfl

/-! ### The row checker -/

/-- Row `n` is the successor of row `r` for the letter `x`, and the local inequality holds. -/
def checkMove (r n x : ℕ) : Bool :=
  suffixCode n == (4 * suffixCode r + x + 1) % 1024 &&
  windows n == moved (endAt (suffixCode r) x) (windows r) &&
  Nat.ble (1 + pot n) (pot r +
    bif opens (endAt (suffixCode r) x) (windows r) then weightOf (endAt (suffixCode r) x) else 0)

/-- The complete check of row `j`, for all three letters. -/
def checkRow (j : ℕ) : Bool :=
  let r := rowCode j
  validSuffix 5 (suffixCode r) && noRepeat (windows r) &&
  checkMove r (rowCode (nextRow r 0 % 6397)) 0 &&
  checkMove r (rowCode (nextRow r 1 % 6397)) 1 &&
  checkMove r (rowCode (nextRow r 2 % 6397)) 2

/-- The set opened by the automaton is the one the checker uses: the word `endAt …` or nothing. -/
theorem opened_eq {r : ℕ} (hv : validSuffix 5 (suffixCode r) = true) (x : Letter) :
    (step M (rowState r) x).2 = Finset.univ.filter fun i : Fin M.size =>
      opens (endAt (suffixCode r) x) (windows r) = true ∧ endAt (suffixCode r) x = i := by
  have hs := (suffix_spec (c := suffixCode r) (Nat.mod_lt _ (by decide)) hv x).2
  ext i
  simp only [step, rowState, Finset.mem_filter, Finset.mem_univ, true_and]
  erw [hs i]
  simp only [beq_iff_eq, opens, Bool.and_eq_true, Option.isNone_iff_eq_none, Nat.blt_eq]
  constructor
  · rintro ⟨h, he⟩
    exact ⟨⟨by rw [he]; exact i.isLt, by rw [he]; exact h⟩, he⟩
  · rintro ⟨⟨-, h⟩, he⟩
    exact ⟨by rw [← he]; exact h, he⟩

theorem sum_opened {r : ℕ} (hv : validSuffix 5 (suffixCode r) = true) (x : Letter) :
    ∑ i ∈ (step M (rowState r) x).2, weight i =
      ((bif opens (endAt (suffixCode r) x) (windows r) then
        weightOf (endAt (suffixCode r) x) else 0 : ℕ) : ℤ) := by
  rw [opened_eq hv]
  cases ho : opens (endAt (suffixCode r) x) (windows r) with
  | false => simp
  | true =>
    have hlt : endAt (suffixCode r) x < M.size := by
      simp only [opens, Bool.and_eq_true, Nat.blt_eq] at ho
      exact ho.1
    have : (Finset.univ.filter fun i : Fin M.size => true = true ∧ endAt (suffixCode r) x = i) =
        {⟨_, hlt⟩} := by
      ext i
      simp [Fin.ext_iff, eq_comm]
    rw [this, Finset.sum_singleton, (wordInfo_spec _).2.2]
    rfl

theorem state_of_checkMove {r n : ℕ} (hv : validSuffix 5 (suffixCode r) = true)
    (hr : noRepeat (windows r) = true) {x : Letter} (h : checkMove r n x = true) :
    rowState n = (step M (rowState r) x).1 := by
  simp only [checkMove, Bool.and_eq_true, beq_iff_eq] at h
  obtain ⟨⟨hs, hw⟩, -⟩ := h
  have spec := suffix_spec (c := suffixCode r) (Nat.mod_lt _ (by decide)) hv x
  refine State.ext ?_ (funext fun i => ?_)
  · simp only [rowState, step]
    rw [hs]
    exact spec.1
  · simp only [rowState, step]
    erw [spec.2 i, hw, lookup_moved hr _ i.isLt, (wordInfo_spec i).1, (wordInfo_spec i).2.1]

/-- **Soundness of the checker.** -/
theorem rowValid_of_checkRow {j : Fin 6397} (h : checkRow j = true) : cert.RowValid j := by
  simp only [checkRow, Bool.and_eq_true] at h
  obtain ⟨⟨⟨⟨hv, hr⟩, h0⟩, h1⟩, h2⟩ := h
  have hx : ∀ x : Letter, checkMove (rowCode j) (rowCode (cert.next j x)) x = true := fun x =>
    match x with
    | 0 => h0
    | 1 => h1
    | 2 => h2
  refine ⟨Int.ofNat_nonneg _, fun x => state_of_checkMove hv hr (hx x), fun x => ?_⟩
  have h := hx x
  simp only [checkMove, Bool.and_eq_true, Nat.ble_eq] at h
  have hsum := sum_opened hv x
  have hle := h.2
  show 1 ≤ (pot (rowCode j) : ℤ) - (pot (rowCode (cert.next j x)) : ℤ) +
    ∑ i ∈ (step M (rowState (rowCode j)) x).2, weight i
  rw [hsum]
  omega

/-- Check `n` rows from row `a` on. -/
def checkRange : ℕ → ℕ → Bool
  | 0, _ => true
  | n + 1, a => checkRow a && checkRange n (a + 1)

theorem checkRange_spec {n a : ℕ} (h : checkRange n a = true) {j : ℕ} (h1 : a ≤ j) (h2 : j < a + n) :
    checkRow j = true := by
  induction n generalizing a with
  | zero => omega
  | succ n ih =>
    simp only [checkRange, Bool.and_eq_true] at h
    rcases Nat.eq_or_lt_of_le h1 with rfl | h1
    · exact h.1
    · exact ih h.2 h1 (by omega)

/-! ### The source -/

theorem source_eq : cert.decode cert.source = initialState M := by
  refine State.ext ?_ (funext fun i => ?_)
  · decide +kernel
  · revert i
    decide +kernel

theorem source_potential : cert.potential cert.source = 6 := by decide +kernel

end ZiminF33.Cert
