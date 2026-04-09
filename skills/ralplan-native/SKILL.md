---
name: ralplan-native
description: Consensus planning alias for plan-native.
argument-hint: "[--interactive] <task description>"
---

# Ralplan Native

`ralplan-native` is `plan-native --consensus`.

## Sequence

1. Planner creates the draft plan and option summary.
2. Architect reviews the draft.
3. Critic reviews the revised result.
4. Iterate until the plan is strong enough or the loop limit is reached.

Architect and Critic are sequential, never parallel.

## Required Final Sections

- Principles
- Decision Drivers
- Viable Options
- ADR
- Recommended staffing guidance
- Verification ownership

## Handoff Rule

- if the work is mostly single-owner with strong verification, hand off to `ralph-native`
- if the work clearly decomposes into bounded parallel lanes, hand off to `team-native` design guidance
- do not implement inside the planning skill
