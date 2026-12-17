import ZiminF37.L6.Final

open Lean Elab Command in
run_cmd do
  for mod in (← getEnv).header.moduleNames do
    logInfo m!"L6_IMPORT {mod}"
