import ZiminF37.L3.Final

/-! Executable controls of the L3 cut and scan over seven letters. Letters are `a,…,g = 0,…,6`.
Every value below is evaluated by the kernel from the same functions used in the theorems. -/

open ZiminF37 ZiminF37.L3

private def cutView (w : List Letter) := (pieces w).map fun s => (s.start, s.size)
private def intervals (w : List Letter) := (scan w).map fun a => (a.pieceId, a.start, a.finalPos)
private def entrances (w : List Letter) := (scan w).map fun a => (a.before.length, a.internal.length)
private def starts (w m : List Letter) := ((scan w).filter (·.label == m)).map Charge.start
private def chainsOf (w : List Letter) :=
  (scan w).map fun a => (a.chain.pieceId, a.chain.rank, a.chain.first, a.chain.last)
private def labels (w : List Letter) := (scan w).map Charge.label
private def returnIndices (w m : List Letter) :=
  (List.range (scan w).length).filter fun i => ((scan w)[i]?.map Charge.label) == some m
private def phases (w : List Letter) :=
  (scan w).map fun a => (a.runId - (a.chain.first - (a.internal.length + 1))) % (a.internal.length + 1)

-- The empty word: no pieces, no deletions, no charges.
example : cutView [] = [] := by decide +kernel
example : gaps [] = [] := by decide +kernel
example : deleted [] = ∅ := by decide +kernel
example : scan [] = [] := by decide +kernel

-- Incomplete alphabets: two letters only, and five of seven letters.
example : cutView [0,1,0,1,0] = [(0,5)] := by decide +kernel
example : labels [0,1,0,1,0] = [[0,1,0],[1,0,1],[0,1,0]] := by decide +kernel
example : labels [0,1,2,3,4,0] = [[0,1,2,3,4,0]] := by decide +kernel

-- Long runs: lengths 3 and 4 keep a zero-width cut, lengths 5 and 6 delete one or two letters.
example : cutView [0,0,0] = [(0,2),(2,1)] := by decide +kernel
example : cutView [0,0,0,0] = [(0,2),(2,2)] := by decide +kernel
example : cutView [0,0,0,0,0] = [(0,2),(3,2)] := by decide +kernel
example : cutView [0,0,0,0,0,0] = [(0,2),(4,2)] := by decide +kernel
example : deleted [0,0,0] = ∅ := by decide +kernel
example : deleted [0,0,0,0] = ∅ := by decide +kernel
example : deleted [0,0,0,0,0] = {2} := by decide +kernel
example : deleted [0,0,0,0,0,0] = {2,3} := by decide +kernel

-- Six letters with a run of length six: six cuts, seven pieces, twelve deletions.
private def sixLong : List Letter := ([0,1,2,3,4,5] : List Letter).flatMap (List.replicate 6)
example : (gaps sixLong).length = 6 := by decide +kernel
example : cutView sixLong = [(0,2),(4,4),(10,4),(16,4),(22,4),(28,4),(34,2)] := by decide +kernel
example : deleted sixLong = {2,3,8,9,14,15,20,21,26,27,32,33} := by decide +kernel

-- Boundaries between pieces: no charge through a cut; a charge restarts in the next piece.
example : cutView [0,1,1,1,0] = [(0,3),(3,2)] := by decide +kernel
example : intervals [0,1,1,1,0] = [] := by decide +kernel
example : cutView [0,0,0,1,2,3,4,0] = [(0,2),(2,6)] := by decide +kernel
example : intervals [0,0,0,1,2,3,4,0] = [(1,2,7)] := by decide +kernel
example : entrances [0,0,0,1,2,3,4,0] = [(5,4)] := by decide +kernel
-- A cut at length three is 2+1 and reads 1+2 backwards.
example : ((cutView [0,0,0]).map Prod.snd).reverse = [1,2] := by decide +kernel

-- Overlapping and adjacent occurrences of aba: distances |m|-1 = 2 and |m| = 3.
example : starts [0,1,0,1,0] [0,1,0] = [0,2] := by decide +kernel
example : starts [0,1,0,0,1,0] [0,1,0] = [0,3] := by decide +kernel

-- Single returns of ranks one to five, with the actual entry tail length.
example : entrances [0,1,0] = [(2,1)] := by decide +kernel
example : entrances [0,1,2,0] = [(3,2)] := by decide +kernel
example : entrances [0,1,2,3,0] = [(4,3)] := by decide +kernel
example : entrances [4,5,0,1,2,3,0] = [(6,3)] := by decide +kernel
-- abcdea: rank 4 from a tail of five runs.
example : entrances [0,1,2,3,4,0] = [(5,4)] := by decide +kernel
-- fabcdea: rank 4 from a tail of six runs.
example : entrances [5,0,1,2,3,4,0] = [(6,4)] := by decide +kernel
-- abcdefa: rank 5 from a tail of six runs.
example : entrances [0,1,2,3,4,5,0] = [(6,5)] := by decide +kernel
example : labels [0,1,2,3,4,5,0] = [[0,1,2,3,4,5,0]] := by decide +kernel
-- fabcdeab: the second return of the same rank-4 chain enters from exactly five runs.
example : entrances [5,0,1,2,3,4,0,1] = [(6,4),(5,4)] := by decide +kernel
example : chainsOf [5,0,1,2,3,4,0,1] = [(0,4,6,7),(0,4,6,7)] := by decide +kernel

-- Several chains and changes of rank.
example : chainsOf [0,1,2,0,1,3,1] = [(0,2,3,4),(0,2,3,4),(0,1,6,6)] := by decide +kernel
example : chainsOf [0,1,2,1,2,3,2,1,4] = [(0,1,3,4),(0,1,3,4),(0,1,6,6)] := by decide +kernel

-- A repeated rank-4 label: letter distance 5 = |m|-1, run indices 5 apart, return indices 5 apart.
private def five : List Letter := [0,1,2,3,4,0,1,2,3,4,0]
example : chainsOf five = List.replicate 6 (0,4,5,10) := by decide +kernel
example : starts five [0,1,2,3,4,0] = [0,5] := by decide +kernel
example : (scan five).map Charge.runId = [5,6,7,8,9,10] := by decide +kernel
example : returnIndices five [0,1,2,3,4,0] = [0,5] := by decide +kernel
example : (labelsOfChain five ⟨0,4,5,10⟩).card = 5 := by decide +kernel
example : phases five = [0,1,2,3,4,0] := by decide +kernel
example : entrances five = List.replicate 6 (5,4) := by decide +kernel
example : (rankBand (pieceRuns five ⟨0,11⟩) 4 5 10).map Run.letter = [1,2,3,4,0,1,2,3,4] := by
  decide +kernel

-- A repeated rank-5 label over six letters.
private def six : List Letter := [0,1,2,3,4,5,0,1,2,3,4,5,0]
example : chainsOf six = List.replicate 7 (0,5,6,12) := by decide +kernel
example : starts six [0,1,2,3,4,5,0] = [0,6] := by decide +kernel
example : returnIndices six [0,1,2,3,4,5,0] = [0,6] := by decide +kernel
example : (labelsOfChain six ⟨0,5,6,12⟩).card = 6 := by decide +kernel
example : phases six = [0,1,2,3,4,5,0] := by decide +kernel
example : entrances six = List.replicate 7 (6,5) := by decide +kernel

-- Internal lengths two inside a rank-5 chain are read from the actual runs.
private def wide : List Letter := [0,1,2,3,4,5,0,1,1,2,3,4,5,0]
example : (scan wide).map (fun a => a.internal.map (·.size)) =
    [[1,1,1,1,1],[1,1,1,1,1],[1,1,1,1,2],[1,1,1,2,1],[1,1,2,1,1],[1,2,1,1,1],[2,1,1,1,1]] := by
  decide +kernel
example : (rankBand (pieceRuns wide ⟨0,14⟩) 5 6 12).map (·.size) = [1,1,1,1,1,1,2,1,1,1,1] := by
  decide +kernel

-- The rank-three band of the inherited interface.
private def phased : List Letter := [4,0,1,1,2,3,3,0,1,2,2]
example : (rankBand (runsFrom 0 phased) 3 5 7).map (·.size) = [2,1,2,1,1] := by decide +kernel
example : (scan phased).map (fun a => a.internal.map (·.size)) =
    [[2,1,2],[1,2,1],[2,1,1]] := by decide +kernel

-- Seven-letter cases with identical rank and different first and later entry lengths.
example : entrances [6,0,1,2,3,4,5,0,1] = [(7,5),(6,5)] := by decide +kernel
example : entrances [0,1,2,3,4,5,6,0] = [(7,6)] := by decide +kernel
example : (rankFourBand (pieceRuns five ⟨0,11⟩) 5 10).map Run.letter =
    [1,2,3,4,0,1,2,3,4] := by decide +kernel
