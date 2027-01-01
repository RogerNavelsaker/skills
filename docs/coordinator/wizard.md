## What it does

Build an interactive Nushell wizard that guides a human through manual steps and captures values safely. Scripts use `#!/usr/bin/env nu` and the shared helpers in `template.nu`.

## When to reach for it

You invoke it by typing `/wizard`, and the agent will not reach for it on its own. Reach for it when you invoke it for provisioning, credentials, dashboards, migrations, and other steps only a human can perform.

## Common questions

**Can an agent run it unattended?**

No. It prompts the human and may open a browser.

## It's working if

- Every stage has exact instructions, captured values land in the intended destination, and irreversible steps have a confirmation gate. Secret prompts disable terminal echo on POSIX terminals.
- The next action or artifact is clear to the person using the skill.

## Where it fits

A human-action helper. Use `nu --ide-check 100 <script.nu>` to inspect its Nushell source. The [repository README](https://github.com/RogerNavelsaker/skills/blob/main/README.md) indexes the full skill set.
