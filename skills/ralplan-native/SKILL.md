---
name: ralplan-native
description: Consensus planning alias for plan-native.
argument-hint: "[--interactive] <task description>"
---

# Ralplan Native

`ralplan-native` is `plan-native --consensus`.

## Artifact Contract

- consensus state: `.codex-native/state/ralplan-{slug}.json`
- draft plan: `.codex-native/plans/{slug}.draft.md`
- architect review: `.codex-native/reviews/architect-{slug}-{timestamp}.md`
- critic review: `.codex-native/reviews/critic-{slug}-{timestamp}.md`
- approved plan: `.codex-native/plans/{slug}.md`

## Sequence

1. Planner creates the draft plan and option summary.
2. Architect reviews the draft.
3. Critic reviews the revised result.
4. Iterate until the plan is strong enough or the loop limit is reached.

Architect and Critic are sequential, never parallel.

## Consensus State

Persist resumable state in `.codex-native/state/ralplan-{slug}.json`.

Follow the shared lifecycle contract in `docs/state-lifecycle.md`.

Example:

```json
{
  "task": "introduce tenant-aware billing limits",
  "status": "in_review",
  "iteration": 2,
  "max_iterations": 5,
  "current_phase": "critic",
  "draft_plan_path": ".codex-native/plans/tenant-aware-billing-limits.draft.md",
  "latest_architect_review": ".codex-native/reviews/architect-tenant-aware-billing-limits-20260409T103000Z.md",
  "latest_critic_review": null,
  "updated_at": "2026-04-09T10:30:00Z"
}
```

## Prompt Routing

- draft and revision role: `planner`
- architectural review role: `architect`
- quality gate role: `critic`

Required order per iteration:
1. `planner`
2. `architect`
3. `planner` revision if needed
4. `critic`

Do not skip `architect`.
Do not replace `critic` with `architect`.

## State Write Rules

You MUST:
- create the state file if missing
- update it on every phase change and iteration change
- refresh `updated_at` on every write
- preserve latest architect and critic review paths across iterations

You MUST NOT:
- store large review text in JSON
- reset iteration history because the plan changed
- skip `updated_at`

## Required Final Sections

- Principles
- Decision Drivers
- Viable Options
- ADR
- Recommended staffing guidance
- Verification ownership

## Review Loop Contract

For each iteration:
1. Planner writes or updates `.draft.md`.
2. Architect reviews the current draft and writes a review artifact.
3. Planner applies accepted changes to the draft.
4. Critic reviews the revised draft and writes a review artifact.
5. If Critic returns `APPROVE`, promote `.draft.md` to the approved plan.
6. If Critic returns `ITERATE` or `REJECT`, increment iteration and continue until the limit is reached.

At iteration limit:
- keep the best draft
- preserve latest review artifacts
- mark state as `status: "needs_user_decision"`
- do not execute

## Final Plan Requirements

The final approved plan must explicitly state:
- why the chosen option won
- what was rejected and why
- who owns verification
- whether `ralph-native` or `team-native` is the recommended execution path
- what evidence proves completion

## Approval Checklist

Do not approve a consensus plan unless all of the following are true:
- architect and critic review artifacts both exist
- the chosen option is justified against at least one alternative
- verification ownership is explicit
- the execution path is explicit
- the handoff packet is complete enough for execution to start without reopening planning

## Handoff Rule

- if the work is mostly single-owner with strong verification, hand off to `ralph-native`
- if the work clearly decomposes into bounded parallel lanes, hand off to `team-native`
- do not implement inside the planning skill

The handoff packet must include:
- approved plan path
- context snapshot path
- latest architect review path
- latest critic review path
- suggested execution mode
- suggested verification command set

## Re-entry Rules

- if `ralplan-{slug}.json` exists, resume from `current_phase`
- if the latest artifact is an architect review with no critic review after it, continue with Critic next
- if the latest artifact is a critic rejection, return to Planner revision before any new review
- if the user changes scope mid-loop, keep old review files and start a new iteration from the draft rather than deleting history
- follow the routing contract in `docs/prompt-skill-contract.md`
