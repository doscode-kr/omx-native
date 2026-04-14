---
name: ralph-native
description: Persistent execute-and-verify loop using native subagents and file state.
argument-hint: "<approved task or plan path>"
---

# Ralph Native

## Purpose

Execute an approved task until completion is proven with fresh evidence.

## Artifact Contract

- context snapshot: `.codex-native/context/{slug}-{timestamp}.md`
- run state: `.codex-native/state/ralph-{slug}.json`
- execution notes: `.codex-native/artifacts/ralph-{slug}-{timestamp}.md`
- verification logs: `.codex-native/artifacts/test-{slug}-{timestamp}.log`
- verification review: `.codex-native/reviews/verify-{slug}-{timestamp}.md`

## State

Persist run state under `.codex-native/state/ralph-{slug}.json`.

Follow the shared lifecycle contract in `docs/state-lifecycle.md`.

Example:

```json
{
  "task": "implement approved audit log export plan",
  "status": "executing",
  "current_phase": "verification",
  "plan_path": ".codex-native/plans/audit-log-export.md",
  "context_path": ".codex-native/context/audit-log-export-20260409T105000Z.md",
  "lanes": [
    {
      "name": "implementation",
      "owner": "executor",
      "status": "complete"
    },
    {
      "name": "verification",
      "owner": "qa-tester",
      "status": "running"
    }
  ],
  "verification_commands": [
    "pnpm test",
    "pnpm build"
  ],
  "last_verified_at": null,
  "open_risks": [
    "export size limits still need load verification"
  ],
  "updated_at": "2026-04-09T10:50:00Z"
}
```

## Prompt Routing

- implementation role: `executor`
- evidence role: `qa-tester`
- final completion gate: `verifier`
- escalation gate for high-risk work: `architect`

Default sequence:
1. `executor` performs bounded implementation
2. `qa-tester` gathers or executes verification
3. `verifier` decides whether completion is proven

Escalate the final gate from `verifier` to `architect` when the change is architectural, security-sensitive, migration-sensitive, or cross-cutting.

## State Write Rules

You MUST:
- create the state file if missing
- update it on every phase change
- refresh `updated_at` on every write
- preserve plan, evidence, and verification review references once recorded

You MUST NOT:
- store large logs in JSON
- claim completion with stale `last_verified_at`
- skip `updated_at`

## Workflow

1. Load or create a context snapshot.
2. Read the approved plan or explicit task.
3. Initialize `ralph-{slug}.json` with phases, lanes, and verification commands.
4. Break the work into bounded lanes.
5. Delegate independent lanes using native subagents.
6. Integrate changes in the leader context.
7. Run verification commands and capture outputs to `.codex-native/artifacts/`.
8. Request independent verification using the `verifier` or `architect` role when needed.
9. Update state with fresh evidence paths and remaining risks.
10. Repeat until acceptance criteria are satisfied.

## Lane Contract

Use lanes only when they have non-overlapping ownership.

Typical lane set:
- implementation lane: production code changes
- evidence lane: tests, logs, repros, and verification artifacts
- cleanup lane: docs or follow-up refactors when clearly separable

Each lane report must state:
- files changed
- checks run
- blockers
- follow-up needed

## Verification Contract

Follow `docs/verification-contract.md` as the shared completion standard.

Before declaring completion:
- every acceptance criterion must map to evidence
- verification commands must be freshly executed in the current run
- failures must be either fixed or listed as explicit blockers
- a verification artifact must be written under `.codex-native/reviews/`

Verification is INVALID if:
- it was not executed in the current run
- logs are missing
- the evidence is partial but the run is marked complete

Minimum verifier review shape:

```md
# Verification: {task}

## Evidence Reviewed
## Checks Executed
## Verdict
## Remaining Risks
```

## Handoff In

When entered from planning, Ralph should receive:
- approved plan path
- context snapshot path
- required verification commands
- known risks
- whether work should remain single-owner

If that packet is incomplete, stop and request `plan-native` refinement rather than guessing.

## Rules

- do not silently reduce scope
- verification must be fresh
- keep one lane focused on regression evidence when the task is non-trivial
- if requirements remain ambiguous, stop and redirect to `deep-interview-native` or `plan-native`
- if a team-style decomposition is clearly better, hand off to `team-native`

## Re-entry Rules

- if `ralph-{slug}.json` exists, resume from `current_phase`
- if code changed outside the recorded plan since the last verification, refresh risks before continuing
- if verification artifacts are stale or missing, rerun verification before claiming progress
- if the work expanded into multiple overlapping lanes, stop and escalate to `team-native` instead of forcing Ralph to own team orchestration
- follow the routing contract in `docs/prompt-skill-contract.md`
