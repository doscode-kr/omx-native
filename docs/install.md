# Installation

## Recommended Paths

For local plugin testing on Windows:

- plugin repo path: `C:\Users\dos\plugins\omx-native`
- marketplace file: `C:\Users\dos\.agents\plugins\marketplace.json`

## Option 1: Local Plugin Install

1. place this repository at `~/plugins/omx-native`
2. create or update `~/.agents/plugins/marketplace.json`
3. register `omx-native` with local source path `./plugins/omx-native`

Example marketplace file:

```json
{
  "name": "local-market",
  "interface": {
    "displayName": "Local Plugins"
  },
  "plugins": [
    {
      "name": "omx-native",
      "source": {
        "source": "local",
        "path": "./plugins/omx-native"
      },
      "policy": {
        "installation": "AVAILABLE",
        "authentication": "ON_INSTALL"
      },
      "category": "Productivity"
    }
  ]
}
```

## Option 2: Template-Only Bootstrap

This is the safer path for immediate use in another project.

1. copy `templates/codex-native/` into the target repository as `.codex-native/`
2. add project-specific rules to the target project's `AGENTS.md`
3. use this repository as the source of truth for prompts, skills, alias policy, and state contracts

If you want Codex to perform the bootstrap for you, point it at [`onboarding.md`](../onboarding.md) from this repository.

Public aliases available now:

- `plan` -> `plan-native`
- `ralplan` -> `ralplan-native`
- `deep-interview` -> `deep-interview-native`
- `ralph` -> `ralph-native`
- `team` -> `team-native` (experimental)

Do not advertise `deepsearch` yet. It is intentionally not part of the public alias surface.

## Current Safety Level

- safe for local experimentation
- safe for template/bootstrap use in another repository
- not yet a production-hardened plugin distribution

## Before Sharing Widely

- confirm the GitHub URLs in `.codex-plugin/plugin.json` match the final published repository
- validate the target project's workflow against `docs/prompt-skill-contract.md`
- decide whether the project should use `ralph-native` only or allow `team-native`
- keep `docs/alias-policy.md` synchronized with any new skill additions
