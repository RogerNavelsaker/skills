---
name: investigating-rigor
description: Get root-cause evidence before fixing bugs, failures, regressions.
---

Use this skill to establish root cause before changing code. A fix is complete when the failure is reproduced, the cause is traced, and verification proves the same failure path is resolved.

## Protocol

1. **Reproduce**
   Run the failing test, command, or smallest reproduction script. Capture the exact error trace, inputs, environment, and expected behavior.

2. **Stabilize the signal**
   If the failure is flaky, run it enough times to identify the pattern. Use timeouts, logs, or targeted assertions instead of broad sleeps.

3. **Trace**
   Use search/grep and targeted file reading to follow data flow from symptom to source. Trace caller/callee paths before making assumptions.

4. **Hypothesize**
   State one concrete root-cause hypothesis and the evidence for it. If multiple hypotheses remain, design the next observation that separates them.

5. **Fix narrowly**
   Apply the smallest change that addresses the confirmed cause. Use exact-match edits against fresh content.

6. **Verify**
   Re-run the original reproduction command. Then run the nearest regression tests or checks. A persistent failure routes back to Trace before the next code change.

7. **Record**
   Use `memory-routing` to preserve durable, non-duplicative root causes or gotchas.

## Escalation Conditions

Ask for direction when:
- Reproduction needs unavailable credentials, services, or data.
- The confirmed cause requires a product or architecture decision.
- Verification would mutate production or external state.

## Completion Gates

- Reproduction captured before editing.
- Trace links symptom to likely source.
- Patch targets the confirmed cause.
- Retry behavior includes an explicit race-tolerance rationale.
- Original failure path passes after the fix.
- Durable knowledge routed through `memory-routing` when appropriate.