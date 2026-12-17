import ZiminF37.L3.Final

open Lean Elab Command in
run_cmd do
  for mod in (← getEnv).header.moduleNames do
    logInfo m!"L3_IMPORT {mod}"
