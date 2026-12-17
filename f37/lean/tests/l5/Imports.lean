import ZiminF37.L5.Final

open Lean Elab Command in
run_cmd do
  for mod in (← getEnv).header.moduleNames do
    logInfo m!"L5_IMPORT {mod}"
