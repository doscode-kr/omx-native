# Skills v1

Initial native skills:
- `plan-native`
- `ralplan-native`
- `deep-interview-native`
- `ralph-native`
- `team-native`

Design constraints:
- no custom MCP requirement
- no `tmux` runtime
- state written to `.codex-native/`
- downstream projects can add overlays without forking the core workflow

Routing contract:
- role routing lives in `docs/prompt-skill-contract.md`
- skills choose when to call prompts
- prompts define how the selected role reasons and reports

Public aliases:
- `plan` -> `plan-native`
- `ralplan` -> `ralplan-native`
- `deep-interview` -> `deep-interview-native`
- `ralph` -> `ralph-native`
- `team` -> `team-native` (experimental)

Do not advertise aliases for `deepsearch`, `trace`, or `ultraqa` yet.
