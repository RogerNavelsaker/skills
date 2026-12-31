---
name: dependency-hygiene
description: Audit dependencies for outdated packages, CVEs, lockfile drift, unused deps.
---

Toolchain installation is covered by [managing-environments](../managing-environments/SKILL.md). This skill covers package-level hygiene — auditing what's *in* the project, not what's on the host.

## Workflow

1. **Identify the ecosystem(s)** — check for `Cargo.toml`, `package.json`, `pyproject.toml`, `go.mod`, `Gemfile`, etc.
2. **Run vulnerability scan** through the active environment:
   - Rust: `cargo audit` or `cargo deny check`
   - JS/TS: `npm audit` or `pnpm audit`
   - Python: `pip-audit` or `uv pip compile --upgrade --dry-run`
   - Go: `govulncheck ./...`
3. **Check for outdated packages:**
   - Rust: `cargo outdated`
   - JS/TS: `npm outdated` or `pnpm outdated`
   - Python: `uv pip list --outdated` or `pip list --outdated`
   - Go: `go list -u -m all`
4. **Check lockfile consistency** — does the lockfile match the manifest? Re-generate if drift detected:
   - Rust: `cargo generate-lockfile && git diff Cargo.lock`
   - JS/TS: `npm ci && git diff package-lock.json` (or pnpm/bun equivalent)
   - Python: `uv pip compile pyproject.toml --output-file=- | diff - requirements.txt`
5. **Check for unused dependencies** (if tool available):
   - Rust: `cargo udeps` or `cargo machete`
   - JS/TS: `depcheck` or `knip`
6. **Summarize findings** — critical CVEs first, then outdated majors, then minors/patches, then unused.

## Severity Triage

| Finding | Action |
|---------|--------|
| Critical CVE in transitive dep | Block merge. Document workaround or pin exclusion. |
| High CVE in direct dep | Block merge. Upgrade or find alternative. |
| Outdated major version | Flag for planned upgrade. Note breaking changes. |
| Outdated minor/patch | Include in current PR if low risk, else defer. |
| Unused dependency | Remove from manifest and lockfile. |

## Recording

Use `memory-routing` to save only durable, non-duplicative dependency discoveries; routine audit results belong in the task report or PR.

## Escalation

Ask for direction when:
- A critical CVE has no fix yet and requires a workaround (pin exclusion, runtime mitigation).
- Upgrading a major version changes public API behavior.
- The project uses private registries requiring credentials not in the environment.