# Skill Audit

## Scope

Reviewed:
- `skills/plan-native/SKILL.md`
- `skills/ralplan-native/SKILL.md`
- `skills/deep-interview-native/SKILL.md`
- `skills/ralph-native/SKILL.md`
- `skills/team-native/SKILL.md`
- supporting contracts in `docs/` and `state-schema/`

## Findings

### MEDIUM: `team-native` still depends on operator judgment in places where a Codex user would want a stronger default

Current state:
- the skill explains the manifest/lane/report structure well
- the merge and completion gate are explicit
- but the dispatch and re-dispatch decisions are still mostly described as leader judgment

Why it matters:
- users can understand the files, but may still hesitate on when to split into 2 lanes vs 3
- the skill is useful, but still better described as experimental than fully general-use

Recommendation:
- keep `team` alias public but mark it experimental
- add one or two example decompositions per common task type later

### MEDIUM: `deep-interview-native` lacks a concrete round cap or threshold policy

Current state:
- the skill defines one-question rounds, transcript format, and handoff artifacts
- but it does not define a maximum round count or a formal stop threshold

Why it matters:
- a Codex user can follow the workflow, but session length may vary too much
- different agents may stop at different levels of ambiguity

Recommendation:
- later add a simple cap such as quick/standard/deep profile defaults
- keep current workflow for now because the core artifact contract is already useful

### LOW: `plan-native` and `ralplan-native` are operationally meaningful, but they still rely on prose terms like "execution-ready" and "strong enough"

Current state:
- artifact contracts, review roles, and re-entry rules are present
- stop conditions are improved relative to the initial draft

Why it matters:
- the skills are usable today
- but future automation would benefit from one tighter checklist for approval

Recommendation:
- later add a short approval checklist shared by both skills

## Applied Follow-ups

The following follow-ups were implemented after this audit:
- `deep-interview-native` now includes profile defaults with max rounds and a stop threshold policy
- `plan-native` and `ralplan-native` now include explicit approval checklists
- `team-native` now includes default 2-lane and 3-lane decomposition guidance

## Residual Risk

- `team-native` should still be treated as experimental because operator judgment remains heavier there than in the other skills
- future automation could still benefit from stronger decomposition heuristics and more worked examples

## Overall Verdict

The current skill set is meaningfully usable in Codex for:
- planning
- consensus planning
- deep clarification
- single-owner execution

`team-native` is also usable, but should be treated as experimental rather than fully hardened.

The important point is that the skills are no longer just decorative docs. They now have:
- artifact contracts
- state file conventions
- handoff rules
- re-entry rules

That is enough to make them practical in real sessions, even though some workflows still need stronger defaults before broad rollout.
