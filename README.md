# omx-native

`omx-native` is a new repository that ports the useful workflow ideas of `oh-my-codex` into a Codex-native plugin pack.

It keeps the good parts:
- reusable prompts
- structured planning and review flows
- durable file-based state

It removes the heavy runtime assumptions:
- no `tmux`
- no `psmux`
- no `.omx` runtime contract
- no custom team mailbox protocol as a hard dependency

## Design Goals

- Codex-native orchestration first: `spawn_agent`, local files, shell, `apply_patch`
- File-based state under project-local `.codex-native/`
- Reusable common plugin with thin project overlays
- Rewrite before copy-paste
- Keep enough upstream attribution for any materially derived text or structure

## Proposed Repository Layout

```text
.
├── .codex-plugin/
│   └── plugin.json
├── prompts/
├── skills/
├── docs/
├── state-schema/
├── templates/
│   └── codex-native/
├── examples/
│   └── project-overlay/
├── AGENTS.md
├── LICENSE
├── NOTICE.md
└── README.md
```

## MVP Scope

Phase 1 of this repository focuses on:
- prompt catalog structure
- `plan-native`
- `ralplan-native`
- `deep-interview-native`
- `ralph-native`
- `team-native` skill draft
- `.codex-native` state schema

Deferred from MVP:
- full `team-native` automation/runtime
- `trace-native`
- `ultraqa-native`
- full parity for every upstream helper

Public alias surface is documented in [`docs/alias-policy.md`](./docs/alias-policy.md).

## Porting Strategy

- `prompts/` are re-authored to fit Codex-native agents and file state.
- `skills/` are rewritten around native tools and local artifacts.
- runtime state is described in [`state-schema/codex-native-schema.md`](./state-schema/codex-native-schema.md)
- upstream mapping and rationale are tracked in [`docs/porting-matrix.md`](./docs/porting-matrix.md)
- architectural delta vs upstream is tracked in [`docs/upstream-delta.md`](./docs/upstream-delta.md)

## State Model

Runtime artifacts live in the target project, not in the plugin repo:

```text
.codex-native/
├── artifacts/
├── context/
├── plans/
├── reviews/
├── specs/
└── state/
```

This repository ships the schema and templates, not a daemon.

## Overlays

Project-specific rules should stay outside the shared workflow pack.

- shared rules live here
- project-specific rules go in target-project `AGENTS.md`
- example overlay lives in [`examples/project-overlay/overlay.md`](./examples/project-overlay/overlay.md)

## Install And Try

Two practical ways to use this in another project:

1. Local plugin path
   - place this repository under `~/plugins/omx-native`
   - add a local plugin entry in `~/.agents/plugins/marketplace.json`
2. Template-only bootstrap
   - copy [`templates/codex-native`](./templates/codex-native) into the target repository as `.codex-native/`
   - copy the relevant prompt/skill docs or keep this repository checked out nearby as the source of truth

Installation details are documented in [`docs/install.md`](./docs/install.md).
For AI-assisted bootstrap in another project, use [`onboarding.md`](./onboarding.md).

Public-facing names are shorter aliases:
- `plan`
- `ralplan`
- `deep-interview`
- `ralph`
- `team` (experimental)

## Upstream Notice

This project is informed by `oh-my-codex` and intentionally preserves attribution in [`NOTICE.md`](./NOTICE.md). The goal is not feature parity. The goal is a smaller native workflow layer that works in plain Codex sessions.

Upstream repository: `https://github.com/Yeachan-Heo/oh-my-codex`
