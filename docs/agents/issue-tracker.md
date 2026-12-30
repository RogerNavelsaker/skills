# Work items, specs, and plans

Use `seeds` for work items, triage, labels, priorities, and dependency edges. Use `espalier` for specs and ordered plans. These tools own separate git-native records and refer to each other by IDs.

## Seeds

Use `--format json` or `--robot` for machine output. The active status spelling is `in-progress`. List/filter with `seeds list`, triage with `seeds triage`, and orient with `seeds graph`, `seeds priority`, `seeds insights`, `seeds tracks`, `seeds find-cycles`, and `seeds ready`.

Create work with `seeds create --title ...`. Claim with `seeds update --claim --as <agent> <id>`. Add a dependency with `seeds dep add <id> <blocker-id>`, and close finished or rejected work with `seeds close <id>`. Edit one label at a time with `seeds label add <id> <label>` and `seeds label rm <id> <label>`.

## Specs and plans

Create a spec with `espalier spec create <id> --title ... --seed <seed-id>`. Create a plan with `espalier plan create <id> --title ... --seed <seed-id> --spec <spec-id> --step ...`; repeat `--step` for the ordered plan. Review the frontier with `espalier ready` and validate a specific artifact with `espalier verify <id>`.

## Durable notes

Use `mulch prime --render markdown` to load relevant structured expertise. Search and update it with `mulch search`, `mulch record`, `mulch outcome`, and `mulch validate`. Confirm exact flags with the installed command's `--help` when a version differs.
