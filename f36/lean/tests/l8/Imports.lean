import ZiminF36

open Lean Elab Command in
run_cmd do
  for mod in (← getEnv).header.moduleNames do
    logInfo m!"L8_IMPORT {mod}"
