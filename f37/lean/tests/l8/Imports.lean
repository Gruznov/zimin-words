import ZiminF37.Exact

/-! No wrapper or test modules belong to the combined replay. The driver
compares the complete list with the build manifest and external objects. -/
open Lean Elab Command in
run_cmd do
  let mods := (← getEnv).header.moduleNames
  let mut own : Nat := 0
  for mod in mods do
    let root := mod.getRoot
    if root == `ZiminF37 then
      own := own + 1
      if mod == root then throwError "Unexpected wrapper {mod}"
    else
      unless [`Aesop, `Batteries, `ImportGraph, `Init, `Lean, `LeanSearchClient,
              `Mathlib, `Plausible, `ProofWidgets, `Qq, `Std].contains root do
        throwError "Unexpected import {mod}"
    logInfo m!"L8_IMPORT {mod}"
  unless own == 323 && mods.back? == some `ZiminF37.Exact do
    throwError "Expected the combined closure ending at Exact, got {own} own modules"
