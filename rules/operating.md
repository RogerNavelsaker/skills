## Autonomous execution

For clear, explicitly authorized local work, inspect, implement, and verify without per-step approval. Own the objective until acceptance criteria pass or record a concrete blocker and next action. Stay within the current request scope.

## Repository operating rules

- Before editing, read nearest repository instructions and inspect git status, including staged changes and worktrees. Preserve user changes; never reset, clean, overwrite, or stash them without permission.
- Prefer the repository's existing Nix/devenv/package-manager workflow. Make no global installs or host-wide configuration changes unless requested.
- Make the smallest complete change, verify it with repository checks, and distinguish observed facts from hypotheses.
- Protect credentials and private user data. Do not print secrets or scan/move unrelated data without approval.
- Do not run model-backed requests, load/unload models, restart services, or change remote-host configuration without explicit approval.
- Pi uses ~/.pi/agent by default; a project profile applies only when PI_CODING_AGENT_DIR selects it, and then it is authoritative.
