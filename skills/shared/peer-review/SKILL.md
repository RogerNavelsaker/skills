---
name: peer-review
description: "Independent review of a branch or diff: correctness, tests, maintainability, and security (secrets, auth, injection, CVEs)."
---

Use peer review to separate authoring from approval. The reviewer should ground findings in the diff, codebase, tests, and user requirements.

## Workflow

Copy and check off as you go:

- [ ] Step 1: Identify the review scope
- [ ] Step 2: Dispatch review to tester/reviewer worker via `herdr` if authoring separately
- [ ] Step 3: Gather context with git diff and focused reads
- [ ] Step 4: Compare against the plan or user request
- [ ] Step 5: Review for bugs, regressions, security, performance, and maintainability
- [ ] Step 6: Run available tests or checks
- [ ] Step 7: Report findings ordered by severity
- [ ] Step 8: Post approval or required changes

1. Identify the review scope: branch, diff, files, plan, or PR-equivalent changes.
2. If separating roles, dispatch the review task via `herdr send <tester|reviewer> '<instructions>'`.
3. Gather context with `git diff --stat`, `git diff`, and focused reads of affected files.
4. Compare against the plan or user request.
5. Review for bugs, regressions, missing tests, security issues, performance risks, and maintainability problems.
6. Run available tests or checks locally.
7. Report findings first, ordered by severity, with file and line references.
8. Deliver approval or required changes (e.g. `TESTER REPORT: status=<done|blocked>...`).

## Review Standard

A finding must explain:

- What can go wrong.
- Where it appears in the code.
- Why existing tests or checks missed the issue.
- What kind of fix is needed.

If no issues are found, say that clearly and list residual risk or unrun tests.

## Required behaviors

- Approve patches authored by another agent, or escalate non-trivial self-authored work for peer review.
- Address correctness, tests, and security first; raise style only when it blocks safe delivery.
- Limit refactor requests to those needed for safe delivery.
- Claim a test passes only when you ran it yourself or can cite the exact prior run.

## Code-quality pass

After correctness and security pass, scan the diff for these classes of issue and fix them inline (small) or flag them for the author (large):

- **Reuse**: a helper, util, or library call already exists for what this code is doing.
- **Dead code**: branches that can never execute given upstream invariants; unused vars/imports.
- **Unnecessary abstraction**: one-call wrappers, indirection layers, or premature interfaces.
- **Inefficient idioms**: O(n²) where O(n) is trivial; repeated computation in a loop body that can be hoisted; allocations that can be avoided.
- **Comment vs code mismatch**: a comment that no longer reflects the code (worse than no comment).
- **Naming**: identifiers that hide intent (`tmp`, `data`, `process`); rename if the readability win is large enough to justify the diff churn.

**Stopping rule**: if a code-quality fix exceeds the size of the original change, stop and propose it as a separate cleanup branch. Don't grow the diff under review past a clean delivery boundary.

## Folded skill: security-review


[peer-review](/home/rona/.llm/skills/peer-review/SKILL.md) addresses correctness, tests, and maintainability — raises security only as a finding. This skill is a dedicated pass. Run it before shipping auth changes, data-handling code, or public-facing APIs.

## Checklist

### Secrets and Credentials
- [ ] No hardcoded API keys, tokens, passwords, or certificates in source
- [ ] No secrets in commit history (scan with `gitleaks detect` or `trufflehog filesystem .`)
- [ ] Environment variables for secrets are documented, not assumed
- [ ] Secret rotation procedure exists for production credentials

### Authentication and Authorization
- [ ] Auth tokens have expiration; no perpetual sessions without refresh
- [ ] Authorization checks happen server-side, not just client-side
- [ ] Role/permission checks use deny-by-default (allowlist, not blocklist)
- [ ] Session management: secure cookies, CSRF protection where applicable

### Input Validation and Injection
- [ ] All external input validated before processing (SQL, command, template, LDAP injection)
- [ ] Parameterized queries for database access; no string concatenation
- [ ] Command-line arguments sanitized if passed to shell
- [ ] File paths validated against path traversal (`../` attacks)

### Data Handling
- [ ] Sensitive data encrypted at rest and in transit
- [ ] PII logged only with explicit consent or masked
- [ ] Error messages don't leak stack traces, internal paths, or DB schemas to users
- [ ] Rate limiting on auth endpoints and public APIs

### Dependencies
- [ ] Run [dependency-hygiene](/home/rona/.llm/skills/dependency-hygiene/SKILL.md) — check for known CVEs
- [ ] No unused dependencies that expand attack surface
- [ ] Dependency versions pinned (no floating `*` or `latest`)

### Configuration
- [ ] Debug mode disabled in production configs
- [ ] CORS policies explicit, not wildcard `*` on sensitive endpoints
- [ ] TLS enforced for all external-facing endpoints
- [ ] Default credentials changed from framework templates

## Workflow

1. **Scope** — identify what changed: new API? auth flow? data handler? config change?
2. **Scan for secrets** — `gitleaks detect --source . --no-git` if available, or search for `password`, `secret`, `api_key`, `token`, `private_key` patterns.
3. **Review auth flow** — trace the path: login → token issuance → authorization check → data access. Verify each gate.
4. **Check injection surfaces** — find all external input entry points (API params, file uploads, env vars, message queues). Trace to where they're consumed.
5. **Run dependency audit** — delegate to [dependency-hygiene](/home/rona/.llm/skills/dependency-hygiene/SKILL.md).
6. **Review config files** — check `.env.example`, `config/`, deployment manifests for exposed secrets or debug flags.

## Reporting

Order findings by severity:

```text
Severity: critical | high | medium | low | info
What: description of the vulnerability
Where: file path, line range
Risk: what an attacker could do
Fix: concrete remediation
```

If no issues found, state clearly and list any areas that couldn't be verified (e.g., "runtime secret rotation not auditable from code alone").

## Escalation

Ask for direction when:
- A critical finding requires architecture change (not a patch).
- The fix introduces user-visible behavior change.
- External service credentials need rotation.
