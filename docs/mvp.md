# MVP Scope

## Goal

Deliver a small but coherent workflow pack that proves the Codex-native direction before broader porting.

## Included

- root plugin scaffold
- prompt catalog v1
- `plan-native`
- `ralplan-native`
- `deep-interview-native`
- `ralph-native`
- `team-native` skill draft
- `.codex-native` state schema
- `team-native` architecture and operating model

## Excluded

- full CLI tooling
- long-lived daemon or service
- tmux compatibility
- mailbox protocol compatibility
- exact feature parity with `oh-my-codex`
- full `team-native` automation/runtime

## Success Criteria

- a downstream project can understand where state lives
- planning and execution artifacts have canonical paths
- prompts and skills are self-consistent
- `team-native` has a design strong enough to implement later
- attribution and license posture are explicit
