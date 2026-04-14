# Prompt-Skill Contract

## Goal

Define which prompt roles each native skill should use, when they should be invoked, and when escalation to `architect`, `critic`, or `verifier` is mandatory.

Default routing rules live in `docs/auto-routing.md`.

## Core Rule

Skills own workflow. Prompts own role behavior.

- a skill decides which role is needed next
- a prompt defines how that role reasons and reports
- a skill should not silently substitute one critical review role for another

## Role Catalog

| Role Prompt | Primary Use |
| --- | --- |
| `planner` | draft or revise executable plans |
| `analyst` | clarify problem framing, assumptions, and boundaries |
| `architect` | challenge approach soundness and tradeoffs |
| `critic` | reject weak plans, vague reasoning, and poor verification |
| `executor` | implement a bounded slice of approved work |
| `qa-tester` | run or design concrete checks and evidence gathering |
| `verifier` | independently decide whether completion is actually proven |
| `researcher` | gather external or repository-grounded evidence for open questions |
| `code-reviewer` | perform finding-first review of code changes |
| `team-orchestrator` | decompose parallel work into lanes |
| `team-executor` | execute one assigned team lane |

## Skill Routing Matrix

| Skill | Primary Roles | Secondary Roles | Mandatory Review Gate |
| --- | --- | --- | --- |
| `deep-interview-native` | `analyst` | `researcher` | none |
| `plan-native` | `planner` | `analyst`, `critic` in review mode | `critic` only for `--review` |
| `ralplan-native` | `planner` | `architect`, `critic` | both `architect` and `critic` |
| `ralph-native` | `executor` | `qa-tester`, `verifier`, `architect` | `verifier` or `architect` before completion |
| `team-native` | `team-orchestrator` | `team-executor`, `qa-tester`, `verifier`, `architect` | `verifier` or `architect` before completion |

## Public Alias Surface

Use these names when speaking to users or writing onboarding docs:

| Public Alias | Canonical Skill |
| --- | --- |
| `plan` | `plan-native` |
| `ralplan` | `ralplan-native` |
| `deep-interview` | `deep-interview-native` |
| `ralph` | `ralph-native` |
| `team` | `team-native` |

The alias surface is intentionally limited to skills that exist now. `team` should still be presented as experimental. Do not add `deepsearch`, `trace`, or `ultraqa` to the public alias list until those skills are implemented.

## Role Invocation Rules

### `deep-interview-native`

- start with `analyst`
- use `researcher` only when facts must be gathered before asking the next question
- do not use `architect` or `critic` during normal interview rounds

### `plan-native`

- use `planner` for the draft plan
- use `analyst` before or during drafting when the real problem is still underspecified
- use `critic` only for explicit review mode or when the user asks for a plan quality pass
- do not use `executor` inside planning

### `ralplan-native`

- `planner` drafts and revises the plan
- `architect` must review every iteration before `critic`
- `critic` must review every iteration after `architect`
- `architect` and `critic` are not interchangeable

### `ralph-native`

- `executor` owns implementation lanes
- `qa-tester` owns evidence and regression checks when the task is non-trivial
- `verifier` is the default independent completion gate
- escalate the final gate to `architect` when the change is architectural, cross-cutting, or high-risk

### `team-native`

- `team-orchestrator` owns lane decomposition and merge decisions
- `team-executor` owns one bounded lane at a time
- `qa-tester` supports the verification lane
- `verifier` is the default final completion gate
- escalate the final gate to `architect` for high-risk or architecture-sensitive changes

## Escalation Policy

Use `architect` for:
- data model or API boundary changes
- auth, security, migration, or rollback-sensitive work
- changes spanning multiple subsystems

Use `critic` for:
- plan approval
- review of ambiguous or weakly verified plans
- rejection of vague acceptance criteria

Use `verifier` for:
- final completion checks after code and tests exist
- confirmation that evidence maps to acceptance criteria

Use `qa-tester` for:
- building the verification command set
- executing reproducible checks
- recording coverage gaps and repros

## Minimal Execution Sequences

### Interview Sequence

`analyst -> analyst -> researcher (optional) -> analyst -> spec`

### Direct Planning Sequence

`analyst (optional) -> planner -> plan`

### Consensus Planning Sequence

`planner -> architect -> planner revision -> critic -> repeat if needed`

### Execution Sequence

`executor -> qa-tester -> verifier`

Architect can replace the final verifier only when the task is high-risk or architecture-sensitive.

## Artifact Ownership

| Artifact | Owning Skill | Owning Role |
| --- | --- | --- |
| context snapshot | interview/plan/ralph | workflow owner |
| plan draft | `plan-native` / `ralplan-native` | `planner` |
| architect review | `ralplan-native` | `architect` |
| critic review | `plan-native --review` / `ralplan-native` | `critic` |
| interview transcript | `deep-interview-native` | `analyst` |
| verification review | `ralph-native` | `verifier` or `architect` |
| team manifest | `team-native` | `team-orchestrator` |
| lane report | `team-native` | `team-executor` or `qa-tester` |

## Non-Substitution Rules

- do not replace `critic` with `architect` for plan approval
- do not replace `verifier` with `qa-tester` for final completion verdict
- do not use `executor` to approve its own completed work
- do not use `team-orchestrator` for single-owner Ralph execution
- do not use `team-executor` as the final verifier of the whole run

## Implementation Note

If later code is added for automated routing, it should treat this document as the normative mapping until a machine-readable manifest is introduced.
