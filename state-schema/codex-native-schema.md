# `.codex-native` State Schema

## Purpose

`.codex-native/` is the canonical runtime artifact root for downstream projects that use `omx-native`.

## Directory Contract

```text
.codex-native/
├── artifacts/
├── context/
├── plans/
├── reviews/
├── specs/
└── state/
```

## Directory Meanings

### `context/`

Task grounding snapshots before planning or execution.

Suggested filename:
- `{slug}-{timestamp}.md`

Suggested fields:
- task statement
- desired outcome
- known facts
- constraints
- unknowns
- likely touchpoints

### `plans/`

Approved or draft execution plans.

Suggested files:
- `{slug}.md`
- `{slug}.draft.md`
- `adr-{slug}.md`

### `specs/`

Clarified requirement artifacts from interview-style workflows.

Suggested files:
- `{slug}.md`
- `test-spec-{slug}.md`

### `reviews/`

Independent review or verification outputs.

Suggested files:
- `review-{slug}-{timestamp}.md`
- `verify-{slug}-{timestamp}.md`
- `architect-{slug}-{timestamp}.md`
- `critic-{slug}-{timestamp}.md`

### `artifacts/`

Captured command outputs, screenshots, logs, or intermediate evidence.

Suggested files:
- `build-{slug}-{timestamp}.log`
- `test-{slug}-{timestamp}.log`
- `interview-{slug}-{timestamp}.md`

### `state/`

Machine-readable run state for iterative workflows.

Suggested files:
- `ralph-{slug}.json`
- `plan-{slug}.json`
- `ralplan-{slug}.json`
- `interview-{slug}.json`
- `team/{run-id}/manifest.json`

## JSON State Guidance

Keep JSON state small and operational.

Lifecycle rules for creation, update, freshness, and resume live in `docs/state-lifecycle.md`.

Recommended fields:
- `task`
- `status`
- `current_phase`
- `updated_at`
- `plan_path`
- `artifacts`
- `open_risks`

Do not store large transcripts in JSON. Put long narrative artifacts in markdown and reference them by path.

All workflow state writers must:
- create the state file if missing
- update it on every phase change
- refresh `updated_at` on every write
- preserve history-critical references

## Workflow-Specific State Recommendations

### Planning

Recommended fields:
- `mode`
- `status`
- `context_path`
- `draft_plan_path`
- `approved_plan_path`
- `next_action`

### Consensus Planning

Recommended fields:
- `iteration`
- `max_iterations`
- `current_phase`
- `latest_architect_review`
- `latest_critic_review`

### Interview

Recommended fields:
- `profile`
- `current_round`
- `current_focus`
- `ambiguity`
- `transcript_path`
- `spec_path`
- `next_question`

### Ralph

Recommended fields:
- `lanes`
- `verification_commands`
- `last_verified_at`
- `plan_path`
- `context_path`

### Team

Recommended files:
- `team/{run-id}/manifest.json`
- `team/{run-id}/lanes/{lane-id}.json`
- `team/{run-id}/reports/{lane-id}.md`
- `team/{run-id}/events.log`

Recommended manifest fields:
- `run_id`
- `task`
- `status`
- `current_phase`
- `plan_path`
- `context_path`
- `lanes`
- `completion_gate`

Recommended lane fields:
- `lane_id`
- `role`
- `purpose`
- `status`
- `ownership`
- `deliverables`
- `verification`
- `depends_on`
- `report_path`

## Timestamp Convention

Use UTC timestamps in filenames when possible:
- `YYYYMMDDTHHMMSSZ`

Example:
- `.codex-native/context/auth-rollout-20260409T105000Z.md`
