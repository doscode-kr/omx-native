# team-native Template

This folder contains example files for a draft `team-native` run.

`team-native` is manual-first for now.

- leader writes the manifest and lane files
- workers report through lane reports and artifacts
- verification still follows `docs/verification-contract.md`
- JSON updates follow `docs/state-lifecycle.md`

Expected runtime layout:

```text
.codex-native/state/team/{run-id}/
├── manifest.json
├── lanes/
│   ├── lane-01.json
│   └── lane-verify.json
├── reports/
│   ├── lane-01.md
│   └── lane-verify.md
└── events.log
```
