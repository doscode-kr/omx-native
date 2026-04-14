# State Lifecycle

## Purpose

Define when workflow state files are created, updated, resumed, and rejected.

## Core Principle

Markdown holds narrative artifacts. JSON holds small operational state.

## State Write Rules

Every workflow that owns a state file MUST:
- create the state file if it is missing when the workflow starts
- update the state file on every phase change
- refresh `updated_at` on every write
- preserve history-critical fields instead of overwriting them blindly
- keep paths current when a new artifact becomes the latest source of truth

Every workflow MUST NOT:
- store large transcripts, logs, or plan text in JSON
- delete prior review or evidence references just because a new iteration started
- skip `updated_at`
- reset history-critical fields unless the workflow explicitly starts a new run

## History-Critical Fields

Treat these as append-or-preserve fields:
- task identity and slug
- plan or spec paths once referenced by a downstream phase
- latest review artifact paths
- transcript paths
- verification evidence paths
- iteration counters
- lane manifests and report paths

If scope changes materially, preserve the old references and create new artifacts rather than mutating history out of existence.

## Creation Triggers

Create state when one of these starts:
- `deep-interview` starts its first question round
- `plan` starts drafting or review
- `ralplan` starts its first planner pass
- `ralph` starts execution from an approved task or plan
- `team` starts a leader-managed run

## Update Triggers

Update state when any of these happens:
- phase changes
- a new artifact path becomes authoritative
- iteration increments
- verification commands are changed
- blocker or resume status changes
- final verdict changes

## Resume Rules

Before resuming:
1. read the state file
2. verify referenced artifacts still exist
3. reject stale execution claims if the evidence predates the current run
4. continue from `current_phase` unless the workflow contract says to step back

## Ownership Matrix

| Workflow | State File | Primary Writer | Primary Reader |
| --- | --- | --- | --- |
| `deep-interview` | `.codex-native/state/interview-{slug}.json` | `deep-interview-native` | `deep-interview-native`, `plan-native` |
| `plan` | `.codex-native/state/plan-{slug}.json` | `plan-native` | `plan-native`, `ralph-native`, `team-native` |
| `ralplan` | `.codex-native/state/ralplan-{slug}.json` | `ralplan-native` | `ralplan-native`, `ralph-native`, `team-native` |
| `ralph` | `.codex-native/state/ralph-{slug}.json` | `ralph-native` | `ralph-native`, `verifier` |
| `team` | `.codex-native/state/team/{run-id}/manifest.json` and lane files | `team-native` leader and lane owners | `team-native`, `verifier`, `architect` |

## State Size Rule

Keep JSON small enough that a human can inspect it quickly. Put long reasoning, transcripts, or logs in markdown or `.log` files and link them by path.

## Freshness Rule

Execution state is stale when:
- `updated_at` predates the latest code or artifact change that matters
- verification evidence comes from an older run
- state claims `complete` but no current review artifact proves it

Stale execution state must be reopened instead of trusted.
