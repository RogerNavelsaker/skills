---
name: multiplexing-tasks
description: Run long commands and background workers with observable output.
---

## Choose a runner

- Use a normal foreground command when it completes quickly and needs no ongoing observation.
- Use the shell's background-job mechanism or a project task runner for ordinary long-running commands, with output redirected to a named log.
- Use Orca workers only for bounded agent tasks; read the `orchestration` and `orca-cli` skills before Orca commands. Use `multi-agent` for task ownership and worker handoffs.
- Use `warren-dispatch` only when the user explicitly requests Warren tracking.

## Workflow

1. Decide whether the work is an ordinary command or an agent task; select a runner accordingly.
2. State the expected completion signal, log/output location, and timeout or polling approach.
3. Keep long-running work from blocking the caller's interaction loop.
4. Inspect progress and verify the final result rather than trusting process exit alone.
5. Stop only processes or workers created for this task. Save only durable, non-duplicative findings using `memory-routing`.
