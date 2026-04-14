# Installation

## Recommended Model

Treat `omx-native` as:

- a home-installed skill pack for searchable aliases
- a project-local `.codex-native/` state and workflow overlay

This gives you:
- global `$plan`, `$ralph`, and related aliases
- project-local state, plans, reviews, and artifacts

## Option 1: Git Clone + Home Skill Install

This is the recommended path when you want searchable skills such as `$ralph`.

### Install

1. clone the repository into a stable home path
2. run the home install script
3. restart Codex

Example on Windows PowerShell:

```powershell
git clone https://github.com/doscode-kr/omx-native.git <clone-path>
pwsh -File <clone-path>\scripts\install-home-skills.ps1
```

If the current directory is already the repo root:

```powershell
pwsh -File .\scripts\install-home-skills.ps1
```

Installed aliases:

- `plan`
- `ralplan`
- `deep-interview`
- `ralph`
- `team`

The installer writes wrappers into the selected home skills directory:
- `~/.agents/skills/` by default when that directory exists
- otherwise `~/.codex/skills/`

It also writes install metadata to:
- `<selected-skills-home>\omx-native.install.json`

### Update

Rolling update from `main`:

```powershell
pwsh -File <clone-path>\scripts\update-home-skills.ps1 -RepoPath <clone-path> -Force
```

Pinned update to a specific tag:

```powershell
pwsh -File <clone-path>\scripts\update-home-skills.ps1 -RepoPath <clone-path> -Ref v0.1.0 -Force
```

### Move Or Reclone

If the clone path changes, rerun `install-home-skills.ps1` from the new path with `-Force`.
The installed wrappers contain canonical source paths, so moving the repo without reinstalling will break them.

## Recommended Paths

For local plugin testing on Windows:

- plugin repo path: `C:\Users\dos\plugins\omx-native`
- marketplace file: `C:\Users\dos\.agents\plugins\marketplace.json`

## Option 2: Local Plugin Install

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

## Option 3: Template-Only Bootstrap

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
- safe for home-directory skill installation with explicit clone path ownership
- safe for template/bootstrap use in another repository
- not yet a production-hardened plugin distribution

## Before Sharing Widely

- validate `scripts/install-home-skills.ps1` and `scripts/update-home-skills.ps1` on the target OS
- confirm the GitHub URLs in `.codex-plugin/plugin.json` match the final published repository
- validate the target project's workflow against `docs/prompt-skill-contract.md`
- validate the target project's routing notes against `docs/auto-routing.md`
- validate state handling against `docs/state-lifecycle.md`
- validate execution evidence against `docs/verification-contract.md`
- define and publish Git tags for stable installs
- decide whether the project should use `ralph-native` only or allow `team-native`
- keep `docs/alias-policy.md` synchronized with any new skill additions
