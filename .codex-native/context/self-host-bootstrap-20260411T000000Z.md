# Context Snapshot: self-host-bootstrap

## Task Statement
Bootstrap `omx-native` into this repository so the project can use its own Codex-native workflow for maintenance work.

## Desired Outcome
The repository contains a committed `.codex-native/` scaffold, a project-specific workflow note, and initial state artifacts tailored to this docs-and-templates codebase.

## Known Facts
- this repository already ships prompts, skills, templates, and schema documents
- `onboarding.md` defines the bootstrap contract used for downstream projects
- the repository does not currently expose an application build or test runtime
- the main verification burden is document, template, and contract consistency

## Constraints
- keep orchestration native to Codex tools and local files
- do not introduce `tmux`, `psmux`, pane control, or mailbox runtime assumptions
- keep the public alias surface limited to implemented skills
- keep the self-hosted setup concise and operational

## Unknowns
- which `.codex-native/` artifacts should be committed by default versus generated per task
- whether future maintenance work will benefit from `team` often enough to justify richer committed team examples

## Likely Touchpoints
- `.gitignore`
- `AGENTS.md`
- `.codex-native/README.md`
- `.codex-native/plans/`
- `.codex-native/state/`
- `.codex-native/reviews/`
