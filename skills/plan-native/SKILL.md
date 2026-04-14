---
name: plan-native
description: Create execution-ready plans using Codex-native inspection, questions, and file-based state.
argument-hint: "[--direct|--review|--consensus] <task description>"
---

# Plan Native

## Purpose

Turn a request into a grounded plan saved under `.codex-native/plans/`.

## Artifact Contract

- context snapshot: `.codex-native/context/{slug}-{timestamp}.md`
- plan state: `.codex-native/state/plan-{slug}.json`
- working draft: `.codex-native/plans/{slug}.draft.md`
- approved plan: `.codex-native/plans/{slug}.md`
- review output when `--review`: `.codex-native/reviews/review-{slug}-{timestamp}.md`

## Use When

- the task is broad or ambiguous
- the user asks to plan first
- an existing plan needs review
- consensus planning is needed before execution

## Do Not Use When

- the task is a small obvious fix and the user wants direct execution
- a verified approved plan already exists and execution should start

## State File

Persist small resumable state in `.codex-native/state/plan-{slug}.json`.

Follow the shared lifecycle contract in `docs/state-lifecycle.md`.

Example:

```json
{
  "task": "add audit log export support",
  "mode": "direct",
  "status": "drafting",
  "current_phase": "planning",
  "context_path": ".codex-native/context/audit-log-export-20260409T102000Z.md",
  "draft_plan_path": ".codex-native/plans/audit-log-export.draft.md",
  "approved_plan_path": null,
  "next_action": "write acceptance criteria",
  "updated_at": "2026-04-09T10:20:00Z"
}
```

## Prompt Routing

- primary role: `planner`
- supporting role: `analyst` when the request is still poorly framed
- review role: `critic` only for `--review` or explicit plan quality review

Use `analyst` before asking the user for clarification if the problem framing is weak.
Use `critic` only after a concrete plan artifact exists.
Do not call `executor` from this skill.

## State Write Rules

You MUST:
- create the state file if missing
- update it on every phase change
- refresh `updated_at` on every write
- preserve approved plan and review references once created

You MUST NOT:
- store plan body text in JSON
- erase prior draft or review history during revision
- skip `updated_at`

## Workflow

1. Derive a task slug.
2. Reuse or create `.codex-native/context/{slug}-{timestamp}.md`.
3. Inspect the repository before asking about codebase facts.
4. Initialize or update `plan-{slug}.json` with the selected mode and current phase.
5. Choose mode:
   - `--direct`: write the plan immediately from available evidence
   - default: ask one focused question at a time until planning is grounded
   - `--review`: review an existing plan artifact and write the verdict under `.codex-native/reviews/`
   - `--consensus`: run Planner -> Architect -> Critic sequentially
6. Write intermediate work to `.codex-native/plans/{slug}.draft.md`.
7. Promote the draft to `.codex-native/plans/{slug}.md` only when the plan is execution-ready.
8. Update state to `status: "approved"` or `status: "reviewed"` when complete.

## Output Requirements

Every plan must include:
- Requirements Summary
- Acceptance Criteria
- Implementation Steps
- Risks and Mitigations
- Verification Steps

Consensus plans must also include:
- Principles
- Decision Drivers
- Options Considered
- ADR
- Recommended execution mode: `ralph-native` or `team-native`

## Plan Shape

Use this minimum markdown shape:

```md
# Plan: {task}

## Requirements Summary
## Acceptance Criteria
## Implementation Steps
## Risks and Mitigations
## Verification Steps
## Open Questions
```

If repository evidence exists, add a `## Relevant Files` section with concrete paths.

## Approval Checklist

Do not approve a plan unless all of the following are true:
- acceptance criteria are concrete and testable
- implementation steps are specific enough to start execution
- verification steps map to the acceptance criteria
- major risks have explicit mitigations
- the recommended execution mode is named

## Handoff Contract

When the plan is approved, the handoff message must include:
- plan path
- context snapshot path
- unresolved questions, if any
- recommended execution mode
- verification owner

Route handoff as follows:
- ambiguous or blocked by missing intent: hand back to `deep-interview-native`
- single-owner execution with bounded verification: hand to `ralph-native`
- clearly parallelizable execution: hand to `team-native`

## Re-entry Rules

- if `plan-{slug}.json` exists with `status: "drafting"` or `status: "awaiting_input"`, resume from `next_action`
- if `.codex-native/plans/{slug}.draft.md` exists and no approved plan exists, continue refining the draft
- if an approved plan exists and the user asks for changes, copy it back to `.draft.md` before revising
- if repository facts changed materially since the last update, refresh the context snapshot before final approval

## Native Rules

- use repository inspection and native tools only
- ask only about preferences or branching decisions
- keep acceptance criteria testable
- do not implement in the planning context
- follow the routing contract in `docs/prompt-skill-contract.md`
