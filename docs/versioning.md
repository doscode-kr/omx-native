# Versioning

## Purpose

Define how `omx-native` should be versioned when users install it by `git clone` and expose aliases from their home skill directory.

## Version Sources

Use two version signals together:

- Git tags are the install and update boundary
- `.codex-plugin/plugin.json` `version` is the human-readable package version

They should move together for releases.

## Recommended Release Shape

For a stable release:

1. update `.codex-plugin/plugin.json` `version`
2. commit the release changes
3. create a matching Git tag such as `v0.1.0`
4. document upgrade notes if alias behavior or state contracts changed

## Install Modes

### Pinned Install

Use a tag when you want reproducible behavior:

```powershell
git clone https://github.com/doscode-kr/omx-native.git <clone-path>
git -C <clone-path> checkout v0.1.0
pwsh -File <clone-path>\scripts\install-home-skills.ps1
```

### Tracking Install

Stay on `main` when you want the newest changes:

```powershell
git clone https://github.com/doscode-kr/omx-native.git <clone-path>
pwsh -File <clone-path>\scripts\install-home-skills.ps1
```

## Installed Metadata

`install-home-skills.ps1` writes:

- `~/.agents/skills/omx-native.install.json` by default
- or the equivalent path under the selected home skills directory

That file records:
- clone path
- plugin version
- Git branch or tag
- current commit
- installed aliases
- install timestamp

## Update Policy

For stable users:
- fetch tags
- checkout the new tag explicitly
- rerun the update script

For rolling users:
- pull `main`
- rerun the update script

## Compatibility Rule

If a release changes:
- public alias semantics
- required state fields
- verification contract
- `.codex-native/` template layout

then document the migration in release notes and update the installed metadata on reinstall.
