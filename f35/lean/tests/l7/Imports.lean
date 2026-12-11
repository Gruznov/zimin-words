import ZiminF35.Exact

open Lean Elab Command in
run_cmd do
  for mod in (← getEnv).header.moduleNames do
    logInfo m!"L7_IMPORT {mod}"
