---
name: ralph-native
description: Persistent execute-and-verify loop using native subagents and file state.
argument-hint: "<approved task or plan path>"
---

# Ralph Native

## Purpose

Execute an approved task until completion is proven with fresh evidence.

## State

Persist run state under `.codex-native/state/ralph-{slug}.json`.

Minimum fields:
- task
- plan_path
- current_phase
- lanes
- verification_commands
- last_verified_at
- open_risks

## Workflow

1. Load or create a context snapshot.
2. Read the approved plan or explicit task.
3. Break the work into bounded lanes.
4. Delegate independent lanes using native subagents.
5. Integrate changes.
6. Run verification commands.
7. Request independent verification using the `verifier` or `architect` role when needed.
8. Repeat until acceptance criteria are satisfied.

## Rules

- do not silently reduce scope
- verification must be fresh
- keep one lane focused on regression evidence when the task is non-trivial
- if requirements remain ambiguous, stop and redirect to `deep-interview-native` or `plan-native`
- if a team-style decomposition is clearly better, use the `team-native` design in `docs/team-native.md`
