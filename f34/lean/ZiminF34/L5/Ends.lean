import ZiminF34.L4.Certified

set_option maxRecDepth 8192

namespace ZiminF34.L5
open L2 L3

inductive Side | entry | exit
  deriving DecidableEq, Repr
abbrev EndId := ChainId × Side

def sides : Finset Side := {.entry, .exit}

def markedIndex : EndId → Nat
  | (k, .entry) => k.first - 3
  | (k, .exit) => k.last - 1

def markedRun (w : List Letter) (e : EndId) := (L4.runsAt w e.1)[markedIndex e]?
def endWidth (w : List Letter) (e : EndId) := ((markedRun w e).map (fun r : Run => r.size)).getD 0
def endLetter (w : List Letter) (e : EndId) := ((markedRun w e).map Run.letter).getD 0
def shortEnds (w : List Letter) := ((chains w 3) ×ˢ sides).filter (fun e => endWidth w e = 1)

def chainOrder (w : List Letter) (k : ChainId) :=
  ((L4.hitAt w k 0).map fun a => (key a).order).getD []
def orderChains (w σ : List Letter) := (chains w 3).filter (chainOrder w · = σ)

theorem chainOrder_eq {w k r a} (hk : k ∈ chains w r) (ha : a ∈ members w k) :
    chainOrder w k = (key a).order := by
  obtain ⟨g,hg,ig⟩ := entry_exists hk
  have hit := L4.hit_eq (i := 0) hg (by simpa using ig)
  simp only [chainOrder,hit,Option.map_some,Option.getD_some]
  exact chain_order (mem_members.mp ha).1 (mem_members.mp hg).1
    ((mem_members.mp hg).2.trans (mem_members.mp ha).2.symm)

theorem chainOrder_mem {w k} (hk : k ∈ chains w 3) : chainOrder w k ∈ orders := by
  obtain ⟨a,ha⟩ := (chain_data hk).2
  rw [chainOrder_eq hk ha]
  exact Finset.mem_image_of_mem _ (used_legal hk (Finset.mem_image_of_mem _ ha))

theorem order_partition (w : List Letter) :
    orders.biUnion (orderChains w) = chains w 3 := by
  ext k
  constructor
  · intro h
    obtain ⟨σ,_,hs⟩ := Finset.mem_biUnion.mp h
    exact (Finset.mem_filter.mp hs).1
  · intro h
    exact Finset.mem_biUnion.mpr ⟨_, chainOrder_mem h, Finset.mem_filter.mpr ⟨h,rfl⟩⟩

theorem order_unique {w σ τ k} (hs : k ∈ orderChains w σ) (ht : k ∈ orderChains w τ) : σ = τ :=
  (Finset.mem_filter.mp hs).2.symm.trans (Finset.mem_filter.mp ht).2

/-- Both extremes are witnessed by charges in the actual scan. -/
theorem source_bounds {w k} (hk : k ∈ chains w 3) :
    4 ≤ k.first ∧ k.first ≤ k.last ∧ k.last < (L4.runsAt w k).length := by
  obtain ⟨a, ha, ia⟩ := entry_exists hk
  have ge := (L4.member_interval ha).2
  obtain ⟨b,hb,ib⟩ := member_at hk (i := k.last) (by omega) (by rfl)
  obtain ⟨x⟩ := scan_origin (mem_members.mp ha).1
  obtain ⟨y⟩ := scan_origin (mem_members.mp hb).1
  have rank := (member_rank ha).trans (chain_data hk).1
  have ix := x.run_id
  have iy := y.run_id
  have piece := y.piece_at
  rw [← (chain_fields y).1,(mem_members.mp hb).2] at piece
  have runs : L4.runsAt w k = pieceRuns w y.piece := by simp [L4.runsAt,piece]
  rw [runs,y.layout]
  simp only [List.length_append,List.length_cons]
  omega

theorem interval_read {w k} (hk : k ∈ chains w 3) {i : Nat} (hi : i ≤ k.last) :
    ∃ r, (L4.runsAt w k)[i]? = some r :=
  ⟨_, List.getElem?_eq_getElem (by have := (source_bounds hk).2.2; omega)⟩

theorem marked_present {w k} (hk : k ∈ chains w 3) (side : Side) :
    ∃ r, markedRun w (k,side) = some r := by
  have h := source_bounds hk
  cases side <;> apply interval_read hk <;> dsimp [markedIndex] <;> omega

inductive Resource
  | slack (pieceId step : Nat)
  | terminal (pieceId : Nat)
  | one (k : ChainId)
  deriving DecidableEq, Repr
abbrev Destination := Sum Resource EndId

/-- Read the neighboring physical step in the same piece. Total values off the
physical domain are immaterial; bounds and transition facts are separate obligations. -/
def destination (w : List Letter) (e : EndId) : Destination :=
  let k := e.1
  let ss := steps (L4.runsAt w k)
  match e.2 with
  | .entry =>
    match ss[k.first-2]? with
    | some s => if s.rank = 2 then .inr (chainFor k.pieceId ss s,.exit)
                else .inl (.slack k.pieceId (k.first-2))
    | none => .inl (.slack k.pieceId (k.first-2))
  | .exit =>
    match ss[k.last+1]? with
    | none => .inl (.terminal k.pieceId)
    | some s => if s.rank = 2 then .inr (chainFor k.pieceId ss s,.entry)
                else .inl (.one (chainFor k.pieceId ss s))

def receiver (w : List Letter) (e : EndId) : Option (List Letter) :=
  match destination w e with
  | .inl _ => none
  | .inr t => some (chainOrder w t.1)

def pairOf (σ : List Letter) (c : Letter) : Fin 2 := ⟨σ.idxOf c % 2, by omega⟩
def opposite (σ : List Letter) (c : Letter) := σ[(σ.idxOf c + 2) % 4]?.getD 0
def hostAt (σ : List Letter) (c : Letter) := cycle (σ.erase (opposite σ c))

def E (w : List Letter) := ((shortEnds w).filter fun e => receiver w e = none).card
def H (w τ : List Letter) := ((shortEnds w).filter fun e => receiver w e = some τ).card
def pairEnds (w σ : List Letter) (p : Fin 2) := (shortEnds w).filter fun e =>
  chainOrder w e.1 = σ ∧ pairOf σ (endLetter w e) = p
def s (w σ : List Letter) (p : Fin 2) := (pairEnds w σ p).card
def eCount (w σ : List Letter) (p : Fin 2) :=
  ((pairEnds w σ p).filter fun a => receiver w a = none).card
def hCount (w σ : List Letter) (p : Fin 2) :=
  ((pairEnds w σ p).filter fun a => receiver w a ≠ none).card
def atHost (w σ : List Letter) (p : Fin 2) (τ : List Letter) :=
  ((pairEnds w σ p).filter fun a => receiver w a = some τ).card
def deficit (w σ : List Letter) : Int := 4 - ∑ p : Fin 2, ((min 2 (s w σ p) : Nat) : Int)

theorem pair_partition (w σ : List Letter) (p : Fin 2) :
    s w σ p = hCount w σ p + eCount w σ p := by
  exact (Finset.filter_card_add_filter_neg_card_eq_card (s := pairEnds w σ p)
    (fun a => receiver w a = none)).symm.trans (Nat.add_comm _ _)

theorem deficit_bounds (w σ : List Letter) : 0 ≤ deficit w σ ∧ deficit w σ ≤ 4 := by
  simp only [deficit,Fin.sum_univ_two]
  omega

theorem high_loss {w σ : List Letter} (hd : 2 ≤ orderLoss w σ) :
    deficit w σ ≤ 2 * orderLoss w σ := by have := (deficit_bounds w σ).2; omega

end ZiminF34.L5
