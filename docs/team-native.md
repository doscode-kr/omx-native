# team-native Design

## Goal

Reinterpret `team` as Codex-native orchestration built on `spawn_agent` and file-based state instead of `tmux`.

## Status

This document is the normative operating contract for the draft `team-native` skill.

## Current Execution Model

`team-native` is MANUAL orchestration for now.

Leader must:
- assign lanes explicitly
- track state via files under `.codex-native/state/team/{run-id}/`
- own merge decisions in the leader context
- treat helper automation as optional, not assumed

Do not present `team-native` as a push-button runtime.

## Core Model

- one leader context owns orchestration
- 2-4 bounded worker lanes are preferred
- each lane gets explicit file ownership and a concrete outcome
- shared artifacts are written under `.codex-native/state/team/{run-id}/`
- the leader uses the `team-orchestrator` role and workers use the `team-executor` role
- one lane must own verification evidence before the run can close

## Suggested State Layout

```text
.codex-native/state/team/{run-id}/
├── manifest.json
├── plan.md
├── lanes/
│   ├── lane-01.json
│   ├── lane-02.json
│   └── lane-verify.json
├── reports/
│   ├── lane-01.md
│   ├── lane-02.md
│   └── lane-verify.md
└── events.log
```

## Role Routing

- leader role: `team-orchestrator`
- worker role: `team-executor`
- verification support role: `qa-tester`
- final gate: `verifier`
- escalate final gate to `architect` when the work is high-risk or architecture-sensitive

`team-native` should follow the non-substitution rules from `docs/prompt-skill-contract.md`.

## Lane Types

- delivery lane: implements a bounded slice
- research lane: gathers missing facts without editing production files
- verification lane: owns tests, evidence gathering, and final gaps

## Launch Preconditions

Before a leader launches a team run, all of the following must exist:
- a task statement or approved plan
- a context snapshot path
- a completion gate
- at least one verification command or explicit manual verification path

If these are missing, route back to `plan-native` or `ralplan-native`.

## Run ID Convention

Use a deterministic readable run ID:

`{slug}-{timestamp}`

Example:

`audit-log-export-20260409T111500Z`

## Manifest Contract

`manifest.json` is the canonical control file for the run.

Example:

```json
{
  "run_id": "audit-log-export-20260409T111500Z",
  "task": "implement approved audit log export plan with coordinated parallel lanes",
  "status": "running",
  "current_phase": "lane_execution",
  "plan_path": ".codex-native/plans/audit-log-export.md",
  "context_path": ".codex-native/context/audit-log-export-20260409T105000Z.md",
  "leader_role": "team-orchestrator",
  "worker_role": "team-executor",
  "lanes": [
    "lane-01",
    "lane-02",
    "lane-verify"
  ],
  "completion_gate": {
    "all_lanes_terminal": true,
    "verification_lane_required": true,
    "required_verdict": "PASS"
  },
  "verification_commands": [
    "pnpm test",
    "pnpm build"
  ],
  "updated_at": "2026-04-09T11:15:00Z"
}
```

Required manifest fields:
- `run_id`
- `task`
- `status`
- `current_phase`
- `plan_path`
- `context_path`
- `lanes`
- `completion_gate`
- `updated_at`

Allowed `status` values:
- `planning`
- `running`
- `merging`
- `verifying`
- `blocked`
- `complete`
- `cancelled`

## Lane Manifest Contract

Each lane file under `lanes/` is the worker contract for one bounded slice.

Example:

```json
{
  "lane_id": "lane-01",
  "role": "team-executor",
  "purpose": "implement backend export endpoint",
  "status": "running",
  "ownership": {
    "paths": [
      "src/server/export.ts",
      "src/server/routes/export.ts"
    ],
    "read_only_paths": [
      "src/server/auth.ts"
    ]
  },
  "deliverables": [
    "export endpoint implementation",
    "route registration"
  ],
  "verification": {
    "commands": [
      "pnpm test -- export"
    ],
    "manual_checks": []
  },
  "depends_on": [],
  "report_path": ".codex-native/state/team/audit-log-export-20260409T111500Z/reports/lane-01.md",
  "updated_at": "2026-04-09T11:16:00Z"
}
```

Required lane rules:
- ownership paths must be explicit
- lanes must not overlap on write ownership
- `depends_on` may describe order but should be kept minimal
- the verification lane may read everything but should avoid production edits unless explicitly assigned

## Report Contract

Each lane writes one markdown report under `reports/`.

Minimum report shape:

```md
# Lane Report: lane-01

## Summary
## Files Changed
## Checks Run
## Evidence Paths
## Blockers
## Recommended Next Step
```

Example:

```md
# Lane Report: lane-verify

## Summary
Executed regression checks for audit log export and captured failing load case.

## Files Changed
- none

## Checks Run
- `pnpm test`
- `pnpm build`

## Evidence Paths
- `.codex-native/artifacts/test-audit-log-export-20260409T112200Z.log`

## Blockers
- export payloads above 50 MB time out in staging-like repro

## Recommended Next Step
Return to leader for follow-up implementation on streaming behavior.
```

## Leader Operating Loop

1. read plan and context snapshot
2. create `manifest.json`
3. create one lane manifest per lane
4. spawn workers with explicit lane ownership
5. wait for lane reports or blocker signals
6. merge non-overlapping changes in the leader context
7. resolve cross-lane conflicts only in the leader context
8. run verification lane or final verification wave
9. request final `verifier` or `architect` verdict
10. mark manifest terminal only after the completion gate is satisfied

## Merge Contract

The leader must merge using these rules:
- integrate only lanes whose reports are present and whose status is terminal
- if two lanes touched the same write-owned file, stop normal merge and open a conflict-resolution pass
- when a lane is incomplete but another lane depends on it, update the manifest to `blocked`
- after any merge wave, refresh `updated_at` in the manifest and affected lane manifests

Suggested merge note shape in `events.log`:

```text
2026-04-09T11:25:00Z merge lane-01 accepted files=2 conflicts=0
2026-04-09T11:26:00Z merge lane-02 deferred reason=depends_on:lane-01
```

## Resume and Re-entry

To resume a stopped or interrupted run:
- read `manifest.json`
- inspect all lane manifests and reports
- treat any lane without a report and without terminal status as in-progress or unknown
- do not respawn a completed lane unless the plan or owned files changed materially
- write a new `events.log` entry before re-dispatching work

## Failure Semantics

When a lane fails:
- preserve its lane manifest
- write a blocker report
- update manifest `status` to `blocked` unless another lane can continue safely
- let the leader choose one of: re-dispatch, narrow the scope, or send the task back to planning

## Completion Gate

A team run is complete only when:
- all required lanes are terminal
- the verification lane report exists
- final verifier verdict is `PASS`
- unresolved blockers are empty or explicitly accepted by the user

## Recommended Lane Shapes

Prefer one of these layouts:

### Two-lane

- `lane-01`: implementation
- `lane-verify`: verification

Use when one worker can own the production change and one verification lane can independently confirm it.

### Three-lane

- `lane-01`: backend or core implementation
- `lane-02`: frontend, docs, or secondary implementation
- `lane-verify`: verification

Use when the secondary slice has non-overlapping write ownership and does not depend on constant back-and-forth merge work.

### Four-lane

- `lane-01`: backend/core
- `lane-02`: frontend/integration
- `lane-03`: research or migration support
- `lane-verify`: verification

Do not exceed four lanes unless the decomposition is exceptionally clear and ownership can stay non-overlapping.

## Orchestration Rules

1. leader loads approved plan or explicit task
2. leader writes `manifest.json` with scope, lanes, and completion gate
3. leader spawns native subagents with non-overlapping ownership
4. workers report changed files and evidence paths
5. leader integrates, resolves conflicts, and decides whether another wave is needed
6. verification lane must pass before the run is considered complete

## Why This Is Better Than Porting tmux Team

- works in plain Codex sessions
- no pane, terminal, or backend dependency
- easier to reason about in one thread
- state is inspectable with normal files
- delegation stays optional and bounded
- expectations are explicit: manual-first now, automation later
