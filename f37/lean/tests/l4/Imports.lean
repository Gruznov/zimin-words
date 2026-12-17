import ZiminF37.L4.Final

open Lean Elab Command in
run_cmd do
  for mod in (← getEnv).header.moduleNames do
    logInfo m!"L4_IMPORT {mod}"
