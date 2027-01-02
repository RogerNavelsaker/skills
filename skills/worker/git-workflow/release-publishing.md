# Release publishing

Release, tag, publish, and announcement actions require separate explicit authorization. A task branch push, merged PR, or release-ready review does not grant that authorization. Stop before any separately gated action when authorization or repository procedure is unclear.

## Preflight

1. Follow the repository's release procedure and identify its default/release branch, clean-tree requirement, version source, changelog format, signing rules, and publication commands. Do not assume `main`, SemVer, or a particular package registry.
2. Verify the exact candidate commit and its required CI. Run the repository verification gate; use `verification-before-completion` and `dependency-hygiene` when available. If either helper is unavailable, run repository-documented checks and record the gap.
3. Prepare a release plan listing the target version, files to change, commits since the prior release, changelog entries, required approvals, tag and publication commands, and rollback or recovery path. Validate the plan against repository policy before executing it.
4. Run each available dry run before the corresponding version bump, tag, or publish action.

## Version, changelog, and tag

- Follow the repository's versioning convention. Do not invent a version scheme when none is documented.
- Update the changelog using project conventions and source entries from commits since the last release.
- Create an annotated tag, signed when repository policy requires signing. Never move a published tag; make a new version/tag for a correction.
- Push a tag only when the release authorization and repository procedure explicitly include it.

## Publish and announce

- Use only the repository's documented publication command and credentials. Prefer its dry-run mode first. Verify the artifact from its published location and smoke-test it when the release procedure requires those steps.
- Announce only when explicitly authorized and through the project-approved channel.
- Record the tag/version, published artifact, verification evidence, announcement location if authorized, and follow-up work. A coordinator may offer `/retro` as an optional human-invoked command when available; do not route workers to it automatically.

## Hotfixes

Use the incident procedure and repository policy to choose a hotfix base. Preserve the release tag and published history. Do not assume a branch name, direct deployment, merge, or forward-port is authorized; hand off any separately gated step.
