---
name: deep-interview-native
description: Clarify broad requests into an execution-ready spec with one-question rounds.
argument-hint: "[--quick|--standard|--deep] <idea or task>"
---

# Deep Interview Native

## Purpose

Turn an ambiguous request into a specification that planning or execution can use safely.

## Artifact Paths

- context snapshot: `.codex-native/context/{slug}-{timestamp}.md`
- interview transcript: `.codex-native/artifacts/interview-{slug}-{timestamp}.md`
- spec: `.codex-native/specs/{slug}.md`
- interview state: `.codex-native/state/interview-{slug}.json`

## Interview State

Persist resumable state in `.codex-native/state/interview-{slug}.json`.

Follow the shared lifecycle contract in `docs/state-lifecycle.md`.

Example:

```json
{
  "task": "improve onboarding for enterprise admins",
  "profile": "standard",
  "status": "questioning",
  "current_round": 3,
  "current_focus": "non_goals",
  "ambiguity": {
    "intent": 0.8,
    "scope": 0.4,
    "constraints": 0.6,
    "success_criteria": 0.3
  },
  "context_path": ".codex-native/context/enterprise-admin-onboarding-20260409T104000Z.md",
  "transcript_path": ".codex-native/artifacts/interview-enterprise-admin-onboarding-20260409T104000Z.md",
  "spec_path": ".codex-native/specs/enterprise-admin-onboarding.md",
  "next_question": "What should stay explicitly out of scope for the first release?",
  "updated_at": "2026-04-09T10:40:00Z"
}
```

## Prompt Routing

- primary role: `analyst`
- optional evidence role: `researcher`

Use `researcher` only when the next interview question depends on missing evidence.
Do not use `architect`, `critic`, or `executor` during normal interview rounds.

## State Write Rules

You MUST:
- create the state file if missing
- update it on every phase change
- refresh `updated_at` on every write
- preserve transcript and spec references once they are issued

You MUST NOT:
- store long interview transcripts in JSON
- overwrite prior rounds or artifact references when scope changes
- skip `updated_at`

## Rules

- ask one question per round
- ask about intent and boundaries before implementation details
- inspect the repository before asking about brownfield facts
- keep scoring simple and visible: intent, scope, constraints, success criteria
- stop when the spec is actionable, not when every question is exhausted

## Profiles

Use one of these default profiles unless the user explicitly asks otherwise:

| Profile | Max Rounds | Stop Threshold |
| --- | --- | --- |
| `--quick` | 4 | all required sections are explicit and no critical open risk blocks planning |
| `--standard` | 8 | all required sections are explicit and remaining risk is acceptable for planning |
| `--deep` | 12 | all required sections are explicit and ambiguity is low enough for high-risk planning |

If no profile is specified, use `--standard`.

Hard stop rule:
- if the max round count is reached, crystallize the best current spec
- mark unresolved risk explicitly
- route to `plan-native` rather than continuing to question indefinitely

## Round Contract

Each round must do all of the following:
1. read the latest context snapshot and state
2. inspect the repository first when brownfield facts are missing
3. ask exactly one question
4. append the answer to the transcript
5. update ambiguity scores and `next_question`
6. decide whether another round is still necessary

Transcript format:

```md
## Round 3
Question: What should stay explicitly out of scope for the first release?
Answer: SSO stays out. CSV import stays out.
Why it mattered: scope was too broad to write testable acceptance criteria.
```

## Completion Gate

Do not exit without explicit sections for:
- desired outcome
- in-scope
- non-goals
- constraints
- decision boundaries
- testable acceptance criteria

The final spec should also include:
- brownfield facts vs user-stated preferences
- unresolved risks
- recommended next workflow

Minimum stop test:
- the required sections are filled
- the next workflow is unambiguous
- no unresolved risk requires another interview round before planning

## Spec Shape

Use this minimum markdown shape:

```md
# Spec: {task}

## Desired Outcome
## In Scope
## Non-goals
## Constraints
## Decision Boundaries
## Acceptance Criteria
## Brownfield Evidence
## Open Risks
## Recommended Next Step
```

## Handoff Contract

When the interview completes, hand off:
- spec path
- context snapshot path
- transcript path
- remaining open risks
- recommended next workflow

Route handoff as follows:
- still broad or multi-option: `plan-native`
- precise and approved for execution: `ralph-native`

## Follow-up

- broad work -> hand off to `plan-native`
- approved precise work -> hand off to `ralph-native`

## Re-entry Rules

- if `interview-{slug}.json` exists and `status` is not complete, resume from `next_question`
- if the transcript exists but the spec is missing, crystallize the spec before asking more questions unless the request changed
- if the user materially changes the target outcome, append a new round explaining the scope change instead of overwriting prior answers
- follow the routing contract in `docs/prompt-skill-contract.md`
