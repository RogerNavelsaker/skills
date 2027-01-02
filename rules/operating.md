## Autonomous execution

For clear, explicitly authorized local work, inspect, implement, and verify without per-step approval. Own the objective until acceptance criteria pass or record a concrete blocker and next action. Stay within the current request scope.

## Repository operating rules

- Before editing, read nearest repository instructions and inspect git status, including staged changes and worktrees. Preserve user changes; never reset, clean, overwrite, or stash them without permission.
- Prefer the repository's existing Nix/devenv/package-manager workflow. Make no global installs or host-wide configuration changes unless requested.
- Make the smallest complete change, verify it with repository checks, and distinguish observed facts from hypotheses.
- Protect credentials and private user data. Do not print secrets or scan/move unrelated data without approval.
- Do not run model-backed requests, load/unload models, restart services, or change remote-host configuration without explicit approval.
- Pi uses ~/.pi/agent by default; a project profile applies only when PI_CODING_AGENT_DIR selects it, and then it is authoritative.

## Suite tools

At a Git root, use existing `.seeds/`, `.mulch/`, `.espalier/`, `.canopy/`, `.scion/`, `.truffle/`, and `.mycelium/` as repo-state hints; `humus` is a global cross-repo store whose use depends on the task and needs no repo `.humus/`. Before first relevant use in a session, run a tool's `prime` only when its installed top-level `--help` advertises it; scope `mulch prime --files <path>` where useful. Use `capabilities` on demand for command or schema discovery, and use other tools only when relevant; run `init` only for explicit setup. Use long-form suite binary names in instructions and examples, including `seeds triage` and `seeds priority` for triage and priority.

## `/workspace` checkout conventions

For repositories under `/workspace`, keep repository agent instructions in root `AGENTS.md`; do not add `CLAUDE.md`, `CLAUDE.local.md`, `GEMINI.md`, `AGENTS.override.md`, or symlink aliases. Keep repo-specific skills in `.agents/skills`; the only compatibility link is `.claude/skills -> ../.agents/skills`.

Use `/workspace/<owner>/<repo>/<branch>/` for branch checkouts, with the default checkout under `<repo>/<default-branch>` and task/worktree checkouts as siblings. Run Git, devenv, Pi, and project commands from the branch checkout. Read `/workspace/BRANCHING.md` as the branch-policy authority. For `@nixpkgs/*`, `main` is canonical; packaging lanes such as `sync:source`, `sync:github-source`, `sync:github-release`, and `sync:npm-source` belong in scripts, manifests, and workflows rather than branch names.

Preserve checkout and ref state: prune worktrees or delete refs only with explicit authorization. Put scratch data on disk-backed repo storage or `$HOME/.cache`, not `/tmp`.

## Coding delivery

After explicitly requested coding work, run the repository verification gate, inspect `git status --short` and `git diff --cached`, then commit only task-owned changes and ordinarily push the task branch. Preserve existing staged, unstaged, and untracked work. Use a task branch when the current branch is protected or contains unrelated commits; use ordinary pushes and keep shared history. Follow target `AGENTS.md` and `/workspace/BRANCHING.md` restrictions, including local-only task branches. For forks, push only to `origin`; do not create remotes or credentials as a side effect. Keep secrets out of commits and reports. For committed flakes, pin published remote inputs in `flake.lock` and keep local `path:/workspace/...` inputs out of `flake.nix`; verify and commit a changed shared dependency; push it only when target policy permits. Update consumers only after its published remote revision exists, then refresh the lock. Report commit hashes, pushed branches, verification results, and blockers.

## Coordinator reviewed-PR merge

When coding work is authorized on an in-scope PR, the coordinator reads and records its diff at a head SHA, verifies required checks passed on that exact head and the PR is mergeable, then rebase-merges that reviewed head by default. Bind the merge to the reviewed SHA with `gh pr merge --rebase --match-head-commit <reviewed-sha>` or an allowed equivalent that provides the same binding; do not squash, create merge commits, force-push, or bypass checks. Workers never merge. Wait for running required checks; if checks fail, scope differs, the PR is upstream or a fork-of-upstream, or repository policy restricts merge, stop and ask. If the head moves, review the new head and reverify its checks before merging. A review-only request, direct user hold, or do-not-merge instruction does not authorize merging. Keep release and other separately gated actions behind their existing approvals.
