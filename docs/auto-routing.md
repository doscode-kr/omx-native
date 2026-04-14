# Auto Routing

## Purpose

Define the default workflow routing order so users and agents do not have to infer it from scattered examples.

## Core Rules

- Always decide the correct skill before executing.
- Never skip planning for non-trivial tasks.
- Prefer the smallest workflow that still preserves clarity and verification.

## Default Routing Logic

1. If the task is ambiguous, missing constraints, or missing acceptance criteria, route to `deep-interview`.
2. If the task has multiple viable options, workflow-policy impact, or high-risk design tradeoffs, route to `ralplan`.
3. If an approved plan already exists, choose execution mode from that plan instead of replanning.
4. If execution is single-owner and verification can stay bounded, route to `ralph`.
5. If execution is clearly parallelizable into 2-4 non-overlapping lanes, route to `team`.

## Mandatory Escalation Rules

- IF task is ambiguous -> `deep-interview`
- IF task is multi-option -> `ralplan`
- IF approved plan exists -> `ralph` or `team`
- IF work is parallelizable -> `team`
- IF verification is unclear -> return to `plan` or `ralplan`
- IF execution uncovers requirement ambiguity -> return to `deep-interview`

## Practical Decision Table

| Situation | Route | Why |
| --- | --- | --- |
| user says "add export feature" with no details | `deep-interview` | intent and acceptance criteria are missing |
| user says "plan export feature" | `plan` | planning is explicitly requested |
| user says "ralplan export feature" | `ralplan` | option and tradeoff review is explicitly requested |
| user gives approved plan path | `ralph` by default | plan already exists and single-owner execution is the safest default |
| plan shows backend/frontend/verification split with non-overlapping ownership | `team` | bounded lane split is available |
| execution reveals plan no longer fits | back to `plan` or `ralplan` | execution should not silently redesign scope |

## Execution Guardrails

- Do not start `ralph` or `team` without either an approved plan or an explicit trivial-task exemption.
- Do not keep interviewing after the next workflow is obvious.
- Do not force `team` when a leader cannot explain lane ownership in one sentence per lane.
- Do not keep `ralph` on work that now needs overlapping parallel lanes.

## Session Examples

### Ambiguous Feature

User input:

```text
Add export feature
```

Route:
- `deep-interview`

### High-Risk Planning

User input:

```text
ralplan export feature
```

Route:
- `ralplan`

### Approved Plan Execution

User input:

```text
ralph .codex-native/plans/export.md
```

Route:
- `ralph`

### Parallel Execution

User input:

```text
team .codex-native/plans/export.md
```

Route only if:
- the plan already names bounded lanes
- verification ownership is explicit
- write ownership does not overlap
