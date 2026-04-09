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

## Rules

- ask one question per round
- ask about intent and boundaries before implementation details
- inspect the repository before asking about brownfield facts
- keep scoring simple and visible: intent, scope, constraints, success criteria
- stop when the spec is actionable, not when every question is exhausted

## Completion Gate

Do not exit without explicit sections for:
- desired outcome
- in-scope
- non-goals
- constraints
- decision boundaries
- testable acceptance criteria

## Follow-up

- broad work -> hand off to `plan-native`
- approved precise work -> hand off to `ralph-native`
