#!/usr/bin/env nu
# A wizard walks a human through a manual procedure, one step at a time.
# Copy this file, edit the stages in `run_wizard`, and run it with `nu`.

def clear-step [] {
  print -n "\u{1b}[2J\u{1b}[3J\u{1b}[H"
}

def pause [message: string = "Press Enter to continue"] {
  let _ = (input $"  ($message) ")
}

def stage [index: int total: int title: string] {
  clear-step
  print $"\n▸ Stage ($index)/($total) · ($title)\n"
}

def say [message: string] { print $"  ($message)" }
def step [message: string] { print $"  • ($message)" }
def warn [message: string] { print $"  ⚠ ($message)" }

def open_url [url: string] {
  print $"  ↗ opening ($url)"
  let opener = (which xdg-open | get -o 0.command)
  if $opener != null {
    try { ^xdg-open $url | ignore } catch { warn $"couldn't open a browser, so visit it manually: ($url)" }
  } else {
    warn $"couldn't find xdg-open, so visit it manually: ($url)"
  }
}

def ask [prompt: string current: string = ""] {
  let shown = if $current == "" { $prompt } else { $"($prompt) [Enter keeps current]" }
  let answer = (input --default $current $"  ($shown) ")
  if $answer == "" { $current } else { $answer }
}

# Nushell's input has no hidden-entry mode. Disable terminal echo while reading
# on POSIX terminals, then restore it on both success and failure.
def ask_secret [prompt: string current: string = ""] {
  let shown = if $current == "" { $prompt } else { $"($prompt) [Enter keeps current]" }
  try {
    ^stty -echo
    let answer = (input $"  ($shown) ")
    ^stty echo
    print ""
    if $answer == "" { $current } else { $answer }
  } catch {|err|
    try { ^stty echo }
    print ""
    error make $err
  }
}

def write_env [env_file: path key: string value: string] {
  let old = if ($env_file | path exists) { open --raw $env_file | lines } else { [] }
  let kept = ($old | where {|line| not ($line | str starts-with $"($key)=") })
  let encoded = ($value | to json -r)
  let updated = ($kept | append $"($key)=($encoded)")
  ($updated | str join (char nl) | save --force --raw $env_file)
  print $"  ✓ wrote ($key) → ($env_file)"
}

# Set these through the CI provider's secure settings UI. Never print values.
def set_secret [name: string] {
  print $"  Set CI secret `($name)` through the provider's secure settings."
  let _ = (input "  Press Enter when it is saved: ")
}

def run_wizard [] {
  let env_file = ".env"
  let total_stages = 1
  clear-step
  print $"\n  Stripe setup\n  ($total_stages) stages\n"
  print "  You drive the browser; this wizard tells you what to do and captures values."
  pause "Ready to start?"

  stage 1 $total_stages "Stripe: API keys"
  say "We'll grab your Stripe test keys and store them for local development and CI."
  open_url "https://dashboard.stripe.com/test/apikeys"
  step "On the API keys page, copy the Publishable key (starts pk_test_)."
  let publishable = (ask "Paste the publishable key:" "")
  step "Click 'Reveal test key' on the Secret key row, then copy it."
  let secret = (ask_secret "Paste the secret key:" "")
  write_env $env_file "STRIPE_PUBLISHABLE_KEY" $publishable
  write_env $env_file "STRIPE_SECRET_KEY" $secret
  set_secret "STRIPE_SECRET_KEY"
  clear-step
  print "\n  ✓ Setup complete\n"
}

run_wizard
