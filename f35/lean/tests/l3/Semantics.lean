import ZiminF35.L3.Final

open ZiminF35.L3

private def cutView (w : List Letter) := (pieces w).map fun s => (s.start,s.size)
private def intervals (w : List Letter) := (scan w).map fun a => (a.pieceId,a.start,a.finalPos)
private def entrances (w : List Letter) := (scan w).map fun a => (a.before.length,a.internal.length)
private def abaStarts (w : List Letter) := ((scan w).filter (·.label == [0,1,0])).map Charge.start

example : cutView [] = [] := by decide +kernel
example : scan [] = [] := by decide +kernel
example : cutView [0,0,0] = [(0,2),(2,1)] := by decide +kernel
example : cutView [0,0,0,0] = [(0,2),(2,2)] := by decide +kernel
example : cutView [0,0,0,0,0] = [(0,2),(3,2)] := by decide +kernel
example : cutView [0,0,0,0,0,0] = [(0,2),(4,2)] := by decide +kernel
example : deleted [0,0,0] = ∅ := by decide +kernel
example : deleted [0,0,0,0] = ∅ := by decide +kernel
example : deleted [0,0,0,0,0] = {2} := by decide +kernel
example : deleted [0,0,0,0,0,0] = {2,3} := by decide +kernel

private def fiveLong : List Letter := ([0,1,2,3,4] : List Letter).flatMap (List.replicate 6)
example : cutView fiveLong = [(0,2),(4,4),(10,4),(16,4),(22,4),(28,2)] := by decide +kernel
example : deleted fiveLong = {2,3,8,9,14,15,20,21,26,27} := by decide +kernel
example : intervals [0,1,1,1,0] = [] := by decide +kernel
example : intervals [0,0,0,1,2,0] = [(1,2,5)] := by decide +kernel
example : intervals [0,1,0,0,0,0,0,2,0] = [(0,0,2),(1,6,8)] := by decide +kernel
example : abaStarts [0,1,0,1,0] = [0,2] := by decide +kernel
example : abaStarts [0,1,0,0,1,0] = [0,3] := by decide +kernel
example : entrances [0,1,2,0] = [(3,2)] := by decide +kernel
example : entrances [0,1,2,3,0] = [(4,3)] := by decide +kernel
example : entrances [4,0,1,2,3,0] = [(5,3)] := by decide +kernel
example : entrances [4,0,1,2,3,0,1] = [(5,3),(4,3)] := by decide +kernel
example : entrances [0,1,2,3,4,0] = [(5,4)] := by decide +kernel
example : ((scan [0,1,2,3,4,0,1,2,3,4,0]).map fun a => (a.chain.first,a.chain.last)) =
    List.replicate 6 (5,10) := by decide +kernel

private def phased : List Letter := [4,0,1,1,2,3,3,0,1,2,2]
private def runs := runsFrom 0 phased
example : (rankThreeBand runs 5 7).map (·.size) = [2,1,2,1,1] := by decide +kernel
example : (scan phased).map (fun a => a.internal.map (·.size)) =
    [[2,1,2],[1,2,1],[2,1,1]] := by decide +kernel
example : (scan phased).map (fun a => (a.chain.first,a.chain.last,a.label.head?)) =
    [(5,7,some 0),(5,7,some 1),(5,7,some 2)] := by decide +kernel

-- An oriented cut at length three has different edge lengths when read backwards.
example : ((cutView [0,0,0]).map Prod.snd).reverse = [1,2] := by decide +kernel
