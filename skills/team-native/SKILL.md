---
name: team-native
description: Coordinate bounded parallel lanes using native subagents and file-based team manifests.
argument-hint: "<approved task or plan path>"
---

# Team Native

## Purpose

Execute a clearly decomposable approved task through bounded parallel lanes without tmux or a custom runtime.

`team-native` is manual-first for now. The leader owns lane assignment, manifest updates, and merge control.

## Artifact Contract

- team spec: `docs/team-native.md`
- team runbook: `docs/team-native-runbook.md`
- run manifest: `.codex-native/state/team/{run-id}/manifest.json`
- lane manifests: `.codex-native/state/team/{run-id}/lanes/{lane-id}.json`
- lane reports: `.codex-native/state/team/{run-id}/reports/{lane-id}.md`
- event log: `.codex-native/state/team/{run-id}/events.log`

Follow the shared lifecycle contract in `docs/state-lifecycle.md`.

## Prompt Routing

- leader role: `team-orchestrator`
- worker role: `team-executor`
- verification support role: `qa-tester`
- final completion gate: `verifier`
- escalate final completion gate to `architect` for high-risk or architecture-sensitive work

Do not let a `team-executor` approve the whole run.

## State Write Rules

You MUST:
- create the manifest and lane files if missing
- update manifest or lane state on every phase or status change
- refresh `updated_at` on every JSON write
- preserve prior lane reports, events, and verification references

You MUST NOT:
- store long lane reports in JSON
- overwrite event history to make the run look linear
- skip `updated_at`

## Use When

- the approved work can be split into 2-4 non-overlapping lanes
- one leader context can merge lane outputs safely
- verification needs its own explicit lane

## Do Not Use When

- ownership boundaries are unclear
- the task is naturally single-owner
- planning is still unsettled

## Workflow

1. load the approved plan and context snapshot
2. derive `run_id = {slug}-{timestamp}`
3. write `manifest.json`
4. write one lane manifest per lane
5. dispatch worker lanes with explicit ownership
6. wait for lane reports and blocker signals
7. merge completed lane outputs in the leader context
8. run the verification lane and collect evidence
9. request final `verifier` or `architect` verdict
10. mark the manifest complete only when the completion gate is satisfied

## Required Inputs

Before starting, confirm:
- approved plan path
- context snapshot path
- verification commands or manual verification path
- lane ownership with non-overlapping write paths

If any input is missing, route back to `plan-native` or `ralplan-native`.

## Completion Gate

Completion requires all of the following:
- all required lanes are terminal
- verification report exists
- final verifier verdict is `PASS`
- unresolved blockers are empty or explicitly accepted

## Recommended Decompositions

Prefer one of these default lane layouts:

### Two-lane

- `lane-01`: implementation
- `lane-verify`: verification

Use this when the task is mostly one code path plus explicit regression checking.

### Three-lane

- `lane-01`: backend or core implementation
- `lane-02`: frontend, docs, or integration slice
- `lane-verify`: verification

Use this when the task has one clear secondary slice that does not overlap write ownership.

If you cannot explain the lane split in one sentence per lane, return to `ralplan-native` or fall back to `ralph-native`.

## Resume Rules

- if `manifest.json` exists, resume from `current_phase`
- do not re-dispatch completed lanes unless their owned files changed materially
- preserve previous lane reports and append to `events.log`

## Source Of Truth

Use `docs/team-native.md` as the normative lane, merge, and failure contract.
Use `docs/verification-contract.md` as the shared completion evidence contract.

Verification is INVALID if:
- it was not executed in the current run
- logs are missing for executed commands
- the verifier only saw partial lane evidence while the run is marked complete
