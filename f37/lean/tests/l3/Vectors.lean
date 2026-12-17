import ZiminF37.L3.Final
import ZiminF37.CheckFree
import Lean.Data.Json

/-!
Executable regression probe outside the proof closure.
Only the input words are embedded. The comparison with the expected reports
from cases.jsonl is made separately by compare.py.
-/
namespace ZiminF37.L3.VectorTest

open Lean (Json toJson)

private def inputs : List String := [
  "", "a", "aa", "aaa", "aba", "aaaa",
  "abac", "abca", "acba", "caba", "aaaaa", "ababa",
  "abacb", "abadc", "abbac", "abcda", "acbad", "adcba",
  "bcaba", "cabba", "cdaba", "dabca", "aaaaaa", "abaaba",
  "abacbc", "abaedc", "abcdea", "acbaed", "adcbae", "aedcba",
  "cbcaba", "cdeaba", "deabca", "eabcda", "aaaaaaa", "aaabaaa",
  "abaaaca", "abacaba", "abacada", "abafedc", "abcabca", "abcdefa",
  "abcdefg", "acaaaba", "acbacba", "acbafed", "adacaba", "adcbafe",
  "aedcbaf", "afedcba", "cdefaba", "defabca", "efabcda", "fabcdea",
  "gfedcba", "abagfedc", "abcaabca", "abcddcba", "abcdefga", "acbaacba",
  "acbagfed", "adcbagfe", "aedcbagf", "afedcbag", "agfedcba", "cdefgaba",
  "defgabca", "efgabcda", "fgabcdea", "gabcdefa", "aaabcdefa", "aabbacdab",
  "abcdabcda", "abcdefgab", "adcbadcba", "afedcbaaa", "badcabbaa", "baedcbafg",
  "bafedcbag", "bagfedcba", "gabcdefab", "gabcdefag", "gafedcbag", "gfabcdeab",
  "abcadefgab", "abcdaabcda", "adcbaadcba", "bagfedacba", "abacadaeafa", "abcdeabcdea",
  "aedcbaedcba", "afaeadacaba", "affedccbbag", "gabbccdeffa", "abcdeaabcdea", "aedcbaaedcba",
  "abbcdeabbcdea", "abcdefabcdefa", "aedcbbaedcbba", "afedcbafedcba", "abcdefaabcdefa", "afedcbaafedcba",
  "abcdefgabcdefga", "agfedcbagfedcba", "aabbccddeeffggaa", "aaggffeeddccbbaa", "abcdefgaabcdefga", "agfedcbaagfedcba",
  "aaaaaabbbbbbccccccddddddeeeeeeffffffgggggg", "ggggggffffffeeeeeeddddddccccccbbbbbbaaaaaa"]

private def letters (s : String) : List Letter :=
  s.toList.map fun c => ⟨(c.toNat - 'a'.toNat) % 7, Nat.mod_lt _ (by decide)⟩

private def spelling (w : List Letter) : String :=
  String.mk (w.map encodeLetter)

private def chargeJson (a : Charge) : Json :=
  Json.arr #[toJson a.pieceId, toJson a.runId, toJson a.chain.rank, toJson a.before.length,
    toJson a.start, toJson a.finalPos, toJson (spelling a.label),
    toJson (String.join (a.internal.map fun r => toString r.size)),
    toJson a.chain.first, toJson a.chain.last]

private def report (s : String) : IO Json := do
  let w := letters s
  unless spelling w == s do
    throw (IO.userError ("input encoding failed on " ++ s))
  let free := ZiminF37.checkFree w
  let header := [("w", toJson s), ("free", toJson free)]
  if !free then
    return Json.mkObj header
  let cut := (pieces w).map fun j => [j.start, j.stop]
  let removed := deleted w
  let indices := (List.range w.length).filter fun i => decide (i ∈ removed)
  unless indices.length == removed.card do
    throw (IO.userError ("out-of-range deletion on " ++ s))
  let charges := ZiminF37.L3.scan w
  for a in charges do
    unless a.chain.rank == a.internal.length && a.chain.pieceId == a.pieceId do
      throw (IO.userError ("chain identity mismatch on " ++ s))
  return Json.mkObj (header ++ [("pieces", toJson cut), ("del", toJson indices),
    ("charges", Json.arr (charges.map chargeJson).toArray)])

private def emitCases : IO Unit := do
  for s in inputs do
    let row ← report s
    IO.println ("L3_VECTOR " ++ row.compress)

#eval emitCases

end ZiminF37.L3.VectorTest
