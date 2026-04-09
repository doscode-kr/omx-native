---
name: plan-native
description: Create execution-ready plans using Codex-native inspection, questions, and file-based state.
argument-hint: "[--direct|--review|--consensus] <task description>"
---

# Plan Native

## Purpose

Turn a request into a grounded plan saved under `.codex-native/plans/`.

## Use When

- the task is broad or ambiguous
- the user asks to plan first
- an existing plan needs review
- consensus planning is needed before execution

## Do Not Use When

- the task is a small obvious fix and the user wants direct execution
- a verified approved plan already exists and execution should start

## Workflow

1. Derive a task slug.
2. Reuse or create `.codex-native/context/{slug}-{timestamp}.md`.
3. Inspect the repository before asking about codebase facts.
4. Choose mode:
   - `--direct`: write the plan immediately
   - default: ask one focused question at a time until planning is grounded
   - `--review`: review an existing plan artifact
   - `--consensus`: run Planner -> Architect -> Critic sequentially
5. Save the plan under `.codex-native/plans/{slug}.md`.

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

## Native Rules

- use repository inspection and native tools only
- ask only about preferences or branching decisions
- keep acceptance criteria testable
- do not implement in the planning context
