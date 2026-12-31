#!/usr/bin/env nu
# Human-in-the-loop reproduction loop.
# Copy this file, edit the steps below, and run it with `nu`.
#
# Two helpers:
#   step "<instruction>"     show instruction, wait for Enter
#   capture "<question>"     ask a question and return the response

def step [instruction: string] {
  print $"\n>>> ($instruction)"
  let _ = (input "    [Enter when done] ")
}

def capture [question: string] {
  print $"\n>>> ($question)"
  input "    > "
}

# --- edit below ---------------------------------------------------------

step "Open the app at http://localhost:3000 and sign in."

let ERRORED = (capture "Click the 'Export' button. Did it throw an error? (y/n)")
let ERROR_MSG = (capture "Paste the error message (or 'none'):")

# --- edit above ---------------------------------------------------------

print "\n--- Captured ---"
print $"ERRORED=($ERRORED)"
print $"ERROR_MSG=($ERROR_MSG)"
