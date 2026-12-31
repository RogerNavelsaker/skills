---
name: managing-environments
description: Use devenv, Nix flakes, and project package managers reproducibly.
---

Use shell commands as the priority for reproducible environment management across devenv, Nix flakes, and local project package managers.

- **devenv**: Use for projects with `devenv.nix` (often paired with `devenv.yaml`): `devenv shell`, `devenv test`, `devenv up`, and `devenv info`.
- **Nix CLI**: Use `nix develop` / `nix flake check` for Nix projects without devenv configuration, or as the project specifically documents.
- **project package manager**: Run inside the active devenv/Nix environment: `cargo`, `npm`, `pnpm`, `uv`, `poetry`, etc.
- **nu**: Use only when structured tables/history make filtering safer than standard shell text processing.

Use absolute project paths explicitly instead of relying on persistent `cd`.

## Selection

Treat devenv as primary when:
- `devenv.nix` exists. Enter the environment with `devenv shell` or prefix a command with `devenv shell -- <command>` when supported by the installed version; check `devenv --help` if syntax differs.
- The project documents devenv as its environment, even if it also has a flake.

Treat Nix as primary when:
- `flake.nix` exists and no devenv configuration exists.
- The user explicitly asks for Nix/flakes.

Use the project package manager directly when:
- No devenv/Nix environment is configured, or the command is read-only and already safe in the current environment.

Do not install packages globally on the host by default. Add tools to the project's devenv/Nix configuration or use its package manager as appropriate.

## Tool Map

| Task | Command | Notes |
|------|---------|-------|
| Enter the project environment | `devenv shell` | Run from the project root |
| Run a project command | `devenv shell -- <cmd>` | Confirm command syntax with `devenv --help` if needed |
| Run devenv checks | `devenv test` | Executes configured checks |
| Start project services | `devenv up` | Uses services configured by the project |
| Run a plain flake environment | `nix develop <abs-dir> -c <cmd>` | When no devenv config is present |
| Check flake health | `nix flake check <abs-dir>` | |

## Package Changes

1. Check the project's existing `devenv.nix` or Nix configuration and follow its conventions.
2. For devenv, add tools through the documented devenv configuration (commonly `packages = [ pkgs.<name> ];` in `devenv.nix`) using the normal code-editing workflow. For plain flakes, edit the flake's dev shell.
3. Verify with `devenv shell -- <tool> --version`, `devenv test`, or the project's documented checks; for flakes, use `nix flake check`.

Resolve package attributes against the project's Nixpkgs version; attribute names can differ from binary names.

## Gotchas

- Verify the active executable with `which <tool>` inside `devenv shell` when behavior is surprising.
- `nix develop -c` runs one command. Wrap multi-step work in `bash -c '...'`.
- Use commands documented by the installed devenv version; CLI syntax may evolve.

Use `memory-routing` to save durable, non-duplicative environment constraints or discoveries. Keep machine-specific paths and transient settings in the owning project or local configuration, not in persistent memory.