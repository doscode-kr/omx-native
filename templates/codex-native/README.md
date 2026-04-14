# Template Tree

Use this template as the initial `.codex-native/` layout in downstream repositories.

```text
.codex-native/
├── artifacts/
├── context/
├── plans/
├── reviews/
├── specs/
└── state/
```

Bootstrap guidance:
- copy the directory structure into the target repository
- start from the `*.example.*` files in each directory
- rename the example file using the canonical slug and timestamp convention
- keep long-form narrative artifacts in markdown and small resumable state in JSON
- follow `docs/state-lifecycle.md` for when to create and update JSON state
- follow `docs/verification-contract.md` for execution evidence requirements

Recommended first files to create in a real project:
- `context/{slug}-{timestamp}.md`
- `plans/{slug}.draft.md`
- `specs/{slug}.md`
- `state/plan-{slug}.json`
