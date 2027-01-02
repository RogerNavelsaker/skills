---
name: managing-environments
description: Use den, Nix flakes, and project package managers reproducibly.
---

Use the repository's den environment as the primary entry point for reproducible project commands. Run den from the project root so it finds the correct manifest and trust context.

- **den**: Use `den env shell` to enter the configured environment and `den env activate` to load it into the current shell. `den --json env activate` provides structured environment data for shell integrations; it does not run `on_enter` hooks.
- **Nix CLI**: Use `nix develop` / `nix flake check` when the repository has no den configuration or specifically documents direct Nix use.
- **project package manager**: Run inside the active den/Nix environment: `cargo`, `npm`, `pnpm`, `uv`, `poetry`, etc.
- **nu**: Use when structured tables/history make filtering safer than standard shell text processing.

Use absolute project paths explicitly instead of relying on persistent `cd`.

## Selection

Treat den as primary when a `den.toml` exists or the project documents den as its environment. Treat Nix as primary when `flake.nix` exists without den configuration or the project explicitly asks for Nix/flakes. Use the project package manager directly when no den/Nix environment is configured, or the command is read-only and already safe in the current environment.

Do not install packages globally on the host. Add tools through the project's den-managed environment or documented package manager.

## Tool Map

| Task | Command | Notes |
|------|---------|-------|
| Enter the project environment | `den env shell` | Run from the project root |
| Activate in the current shell | `den env activate` | Follow the printed shell instructions |
| Load structured environment | `den --json env activate` | Does not run `on_enter` hooks |
| Run a plain flake environment | `nix develop <abs-dir> -c <cmd>` | When no den config is present |
| Check flake health | `nix flake check <abs-dir>` | |

## Package Changes

1. Check the project's `den.toml` and Nix configuration and follow existing conventions and trust policy.
2. Add tools through the den-managed environment configuration or documented project package manager.
3. Verify with `den env shell` followed by the tool version or project checks; for direct Nix flakes, use `nix flake check`.

Resolve package attributes against the project's Nixpkgs version; attribute names can differ from binary names.

## Gotchas

- Verify the active executable with `which <tool>` inside `den env shell` when behavior is surprising.
- `nix develop -c` runs one command. Wrap multi-step work in `bash -c '...'`.
- Use commands documented by the installed den version; CLI syntax may evolve.

Use `memory-routing` to save durable, non-duplicative environment constraints or discoveries. Keep machine-specific paths and transient settings in the owning project or local configuration.
