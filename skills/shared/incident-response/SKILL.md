---
name: incident-response
description: "Contain live production incidents: rollback, hotfix, cherry-pick."
---

[investigating-rigor](../investigating-rigor/SKILL.md) finds root cause before fixing. This skill assumes the fire is already burning — contain first, diagnose later.

## Immediate Containment

Copy and check off as you go:

- [ ] Step 1: Assess blast radius
- [ ] Step 2: Decide rollback or hotfix
- [ ] Step 3: Communicate status

1. **Assess blast radius** — who's affected? What data is at risk? Is it getting worse?
2. **Decide: rollback or hotfix?**
   - Rollback if: last deployment is known-good, change set is small, and rollback has no data migration risk.
   - Hotfix if: rollback is risky (data migration already ran), or the bug existed before the last deploy.
3. **Communicate status** — post to team channel or ticket: what broke, who's affected, ETA for fix, workaround if any.

## Containment Plan

Before executing any rollback or hotfix, produce a `containment-plan.md` with:

- **Affected services**: which systems are impacted
- **Rollback target SHA**: the known-good commit to revert to
- **Blast radius**: what users and data are affected
- **Comms plan**: who needs to be notified and how

### Validate

- Target SHA exists and is reachable from HEAD
- Rollback procedure is reversible (no irreversible data migrations)
- Blast radius is bounded and documented

Only proceed to the next section after validation passes.

## Rollback Path

Copy and check off as you go:

- [ ] Step 1: Identify the good commit
- [ ] Step 2: Verify target commit passes tests locally
- [ ] Step 3: Coordinate with deployment system
- [ ] Step 4: Monitor error rate and health checks
- [ ] Step 5: Document what was rolled back

```text
1. Identify the good commit: `git log --oneline -20`
2. Verify the target commit passes tests locally if time permits
3. Coordinate with deployment system (revert in CI/CD, manual rollback, or blue-green flip)
4. Monitor: confirm error rate drops, health checks pass
5. Document: what was rolled back, why, and ticket for proper fix
```

## Hotfix Path

Copy and check off as you go:

- [ ] Step 1: Create hotfix branch from release tag or main
- [ ] Step 2: Apply minimal fix
- [ ] Step 3: Verify narrowly with affected-area tests
- [ ] Step 4: Get emergency approval
- [ ] Step 5: Commit with conventional prefix
- [ ] Step 6: Deploy hotfix
- [ ] Step 7: Monitor post-deploy
- [ ] Step 8: Follow up with proper fix ticket

1. **Create hotfix branch** from the release tag or main (not from a feature branch):
   ```text
   git checkout -b hotfix/<date>-<slug> <release-tag-or-main>
   ```
2. **Apply minimal fix** — smallest change that stops the bleeding. No refactoring. No unrelated changes.
3. **Verify narrowly** — run tests for the affected area only. Skip broad suites if time-critical; document what was skipped.
4. **Get emergency approval** — request review using the installed [peer-review](../peer-review/SKILL.md) skill or ask the user directly. If peer review is unavailable, show the diff and verification evidence to the user and request approval. One reviewer is enough for hotfixes; review does not authorize deployment or release.
5. **Commit with conventional prefix:**
   ```text
   fix!: <brief description of production impact>

   Incident: <ticket/issue link>
   Rollback: <how to undo if this makes things worse>
   ```
6. **Deploy hotfix** — merge to release branch or tag, trigger deployment.
7. **Monitor post-deploy** — confirm error rate normalizes, health checks pass.
8. **Follow up** — create ticket for proper fix with full [investigating-rigor](../investigating-rigor/SKILL.md) analysis if the hotfix was a workaround.

## Post-Incident

After containment:

Copy and check off as you go:

- [ ] Step 1: Run investigating-rigor on root cause
- [ ] Step 2: Record retrospective findings
- [ ] Step 3: Update monitoring and alerting
- [ ] Step 4: Save gotchas

1. Run [investigating-rigor](../investigating-rigor/SKILL.md) on the root cause (if hotfix was a workaround).
2. If the coordinator profile provides `/retro` and the user asks for or agrees to a retrospective, use it to capture what went well, what failed, and what surprised. Otherwise record those findings in the incident record.
3. Update monitoring/alerting if the incident wasn't caught early enough.
4. Preserve any durable incident lesson through `memory-routing`; keep immediate incident details in the runbook or ticket.

## Escalation

Ask for direction immediately when:
- Data may be corrupted or leaked.
- Rollback requires data migration reversal.
- The incident affects external customers and needs public communication.
- Multiple systems are failing (cascading failure).
