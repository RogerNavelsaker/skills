---
name: ux-audit
description: "Use when a user-facing interface needs an explicit task-based UX review, or approved acceptance/release criteria require UX evidence; include keyboard, accessibility, error recovery, and desktop/mobile behavior where relevant."
---

Review a user-facing interface through concrete user tasks. Work read-only by default and use the current build, supplied recordings, or disposable fixtures; request authorization before editing or changing remote/live state.

## Audit path

1. Capture the interface revision, target users, primary tasks, supported platforms, acceptance criteria, and available local or disposable environment.
2. For each task, record the starting state, user action, observed result, and whether the user can tell what happened. Include empty, loading, success, error, and recovery states that apply.
3. Check keyboard-only completion, focus order and visibility, semantics/labels, contrast or equivalent supplied evidence, and understandable error announcements. State what could not be verified.
4. Review desktop and mobile layouts when both are supported; use the actual responsive views or screenshots and note viewport/device evidence. Do not invent mobile requirements for a desktop-only surface.
5. Report concrete friction with reproducible steps, affected task/state, evidence, user impact, and a proportionate correction plus acceptance check. Separate blocking defects from optional polish.
6. Route implementation to the owning workflow. Use `code-review` for diff correctness and `verification-before-completion` for checks; this audit itself does not authorize edits, release, or rollout.

Canopy is optional. An accessible checkout may provide `canopy render ui-ux-scrutiny`; otherwise use this task walkthrough directly with local interface evidence and no runtime network dependency.
