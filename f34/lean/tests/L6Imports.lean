import ZiminF34.Exact

open Lean Elab Command in
run_cmd do
  for mod in (← getEnv).header.moduleNames do
    logInfo m!"L6_IMPORT {mod}"
