param(
    [string]$RepoPath,
    [string]$SkillsHome,
    [switch]$Force
)

$ErrorActionPreference = "Stop"

function Get-DefaultSkillsHome {
    $agentsSkills = Join-Path $HOME ".agents\skills"
    $codexSkills = Join-Path $HOME ".codex\skills"

    if (Test-Path $agentsSkills) {
        return $agentsSkills
    }

    if (Test-Path $codexSkills) {
        return $codexSkills
    }

    return $agentsSkills
}

function Get-RepoRoot {
    param([string]$StartPath)

    $resolved = Resolve-Path $StartPath
    $candidate = $resolved.Path

    if (Test-Path (Join-Path $candidate ".git")) {
        return $candidate
    }

    return (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
}

function Get-GitValue {
    param(
        [string]$Repository,
        [string[]]$Arguments
    )

    try {
        $value = & git -C $Repository @Arguments 2>$null
        if ($LASTEXITCODE -eq 0) {
            return ($value | Select-Object -First 1)
        }
    }
    catch {
    }

    return $null
}

function New-SkillWrapper {
    param(
        [string]$Alias,
        [string]$Description,
        [string]$ShortDescription,
        [string]$RepoRoot,
        [string]$DestinationRoot,
        [string[]]$CanonicalFiles,
        [string[]]$Examples,
        [string[]]$BehaviorRules
    )

    $destination = Join-Path $DestinationRoot $Alias
    if ((Test-Path $destination) -and -not $Force) {
        throw "Skill directory already exists: $destination. Re-run with -Force to replace it."
    }

    if (Test-Path $destination) {
        Remove-Item -LiteralPath $destination -Recurse -Force
    }

    New-Item -ItemType Directory -Path $destination | Out-Null

    $backtick = [char]96
    $canonicalBulletList = ($CanonicalFiles | ForEach-Object { "- $backtick$($_)$backtick" }) -join [Environment]::NewLine
    $examplesBlock = ($Examples | ForEach-Object { $_.TrimEnd() }) -join [Environment]::NewLine
    $behaviorList = ($BehaviorRules | ForEach-Object { "$_" }) -join [Environment]::NewLine

    $title = [System.Globalization.CultureInfo]::InvariantCulture.TextInfo.ToTitleCase($Alias)
    $skillTemplate = @'
---
name: {0}
description: {1}
metadata:
  short-description: {2}
---

# {3}

This alias wraps the omx-native workflow from:

- `{4}`

## Canonical Source

Read these files before proceeding:

{5}

## Invocation

Typical user inputs:

```text
{6}
```

## Required Behavior

{7}
'@
    $skillBody = [string]::Format(
        $skillTemplate,
        $Alias,
        $Description,
        $ShortDescription,
        $title,
        $RepoRoot,
        $canonicalBulletList,
        $examplesBlock,
        $behaviorList
    )

    Set-Content -LiteralPath (Join-Path $destination "SKILL.md") -Value $skillBody -Encoding utf8NoBOM
}

$repoRoot = Get-RepoRoot -StartPath ($RepoPath ? $RepoPath : $PSScriptRoot)
$skillsRoot = if ($SkillsHome) { $SkillsHome } else { Get-DefaultSkillsHome }

New-Item -ItemType Directory -Path $skillsRoot -Force | Out-Null

$pluginManifestPath = Join-Path $repoRoot ".codex-plugin\plugin.json"
$pluginVersion = "0.0.0"
if (Test-Path $pluginManifestPath) {
    $pluginManifest = Get-Content -LiteralPath $pluginManifestPath -Raw | ConvertFrom-Json
    if ($pluginManifest.version) {
        $pluginVersion = $pluginManifest.version
    }
}

$headCommit = Get-GitValue -Repository $repoRoot -Arguments @("rev-parse", "HEAD")
$branchName = Get-GitValue -Repository $repoRoot -Arguments @("branch", "--show-current")
$exactTag = Get-GitValue -Repository $repoRoot -Arguments @("describe", "--tags", "--exact-match")
$describeRef = Get-GitValue -Repository $repoRoot -Arguments @("describe", "--tags", "--always")
$installedAt = [DateTime]::UtcNow.ToString("o")

New-SkillWrapper -Alias "plan" `
    -Description "omx-native planning workflow for turning a task into an execution-ready plan under .codex-native/." `
    -ShortDescription "Create an execution-ready plan" `
    -RepoRoot $repoRoot `
    -DestinationRoot $skillsRoot `
    -CanonicalFiles @(
        (Join-Path $repoRoot "skills\plan-native\SKILL.md"),
        (Join-Path $repoRoot "docs\auto-routing.md"),
        (Join-Path $repoRoot "docs\state-lifecycle.md"),
        (Join-Path $repoRoot "docs\prompt-skill-contract.md")
    ) `
    -Examples @(
        "plan export feature",
        "plan auth migration"
    ) `
    -BehaviorRules @(
        '1. Treat `.codex-native/` in the current project as the state root.',
        '2. Create or update `.codex-native/state/plan-{slug}.json`.',
        '3. Write the working draft to `.codex-native/plans/{slug}.draft.md`.',
        '4. Promote to `.codex-native/plans/{slug}.md` only when execution-ready.',
        '5. Redirect to `$deep-interview` if requirements are still ambiguous.',
        '6. Redirect to `$ralph` or `$team` only after the plan is approved.'
    )

New-SkillWrapper -Alias "ralplan" `
    -Description "omx-native consensus planning workflow for high-risk or multi-option work." `
    -ShortDescription "Consensus planning with architect and critic" `
    -RepoRoot $repoRoot `
    -DestinationRoot $skillsRoot `
    -CanonicalFiles @(
        (Join-Path $repoRoot "skills\ralplan-native\SKILL.md"),
        (Join-Path $repoRoot "docs\auto-routing.md"),
        (Join-Path $repoRoot "docs\state-lifecycle.md"),
        (Join-Path $repoRoot "docs\prompt-skill-contract.md")
    ) `
    -Examples @(
        "ralplan export feature",
        "ralplan redesign tenant billing"
    ) `
    -BehaviorRules @(
        '1. Treat `.codex-native/` in the current project as the state root.',
        '2. Create or update `.codex-native/state/ralplan-{slug}.json`.',
        '3. Run the Planner -> Architect -> Critic sequence in order.',
        '4. Preserve review history across iterations.',
        '5. Do not execute implementation from this skill.',
        '6. Hand off to `$ralph` or `$team` only after the plan is approved.'
    )

New-SkillWrapper -Alias "deep-interview" `
    -Description "omx-native clarification workflow for ambiguous requests using one-question rounds." `
    -ShortDescription "Clarify ambiguous work before planning" `
    -RepoRoot $repoRoot `
    -DestinationRoot $skillsRoot `
    -CanonicalFiles @(
        (Join-Path $repoRoot "skills\deep-interview-native\SKILL.md"),
        (Join-Path $repoRoot "docs\auto-routing.md"),
        (Join-Path $repoRoot "docs\state-lifecycle.md")
    ) `
    -Examples @(
        "deep-interview add export feature",
        "deep-interview improve onboarding"
    ) `
    -BehaviorRules @(
        '1. Treat `.codex-native/` in the current project as the state root.',
        '2. Create or update `.codex-native/state/interview-{slug}.json`.',
        '3. Ask one question per round.',
        '4. Stop when planning can start safely.',
        '5. Hand off to `$plan` when the work is now actionable.',
        '6. Hand off to `$ralph` only if the request is already precise and approved for execution.'
    )

New-SkillWrapper -Alias "ralph" `
    -Description "omx-native execution workflow for approved tasks with fresh verification and file-based state." `
    -ShortDescription "Execute approved work with verification" `
    -RepoRoot $repoRoot `
    -DestinationRoot $skillsRoot `
    -CanonicalFiles @(
        (Join-Path $repoRoot "skills\ralph-native\SKILL.md"),
        (Join-Path $repoRoot "docs\auto-routing.md"),
        (Join-Path $repoRoot "docs\state-lifecycle.md"),
        (Join-Path $repoRoot "docs\verification-contract.md"),
        (Join-Path $repoRoot "docs\prompt-skill-contract.md")
    ) `
    -Examples @(
        "ralph .codex-native/plans/export-feature.md",
        "ralph approved auth migration plan"
    ) `
    -BehaviorRules @(
        '1. Treat `.codex-native/` in the current project as the state root.',
        '2. Create or update `.codex-native/state/ralph-{slug}.json`.',
        '3. Require an approved plan for non-trivial work.',
        '4. Redirect to `$plan` or `$ralplan` if the handoff packet is incomplete.',
        '5. Redirect to `$deep-interview` if requirements are still ambiguous.',
        '6. Capture current-run verification evidence under `.codex-native/artifacts/`.',
        '7. Write the final verification review under `.codex-native/reviews/`.',
        '8. Reject stale or partial verification when claiming completion.'
    )

New-SkillWrapper -Alias "team" `
    -Description "omx-native manual-first parallel execution workflow using bounded lanes and file-based manifests." `
    -ShortDescription "Manual-first parallel execution" `
    -RepoRoot $repoRoot `
    -DestinationRoot $skillsRoot `
    -CanonicalFiles @(
        (Join-Path $repoRoot "skills\team-native\SKILL.md"),
        (Join-Path $repoRoot "docs\team-native.md"),
        (Join-Path $repoRoot "docs\team-native-runbook.md"),
        (Join-Path $repoRoot "docs\state-lifecycle.md"),
        (Join-Path $repoRoot "docs\verification-contract.md")
    ) `
    -Examples @(
        "team .codex-native/plans/export-feature.md",
        "team approved split frontend backend verification work"
    ) `
    -BehaviorRules @(
        '1. Treat `.codex-native/` in the current project as the state root.',
        '2. Create or update `.codex-native/state/team/{run-id}/manifest.json` and lane files.',
        '3. Keep `team` manual-first. The leader owns lane assignment, merge control, and manifest updates.',
        '4. Do not use `team` when ownership boundaries are unclear.',
        '5. Redirect to `$ralplan` if lane decomposition or verification ownership is still unsettled.',
        '6. Reject completion unless all required lanes are terminal and verification evidence is current.'
    )

$metadata = [ordered]@{
    name = "omx-native-home-install"
    version = 1
    repo_path = $repoRoot
    plugin_version = $pluginVersion
    git = [ordered]@{
        branch = $branchName
        exact_tag = $exactTag
        describe = $describeRef
        commit = $headCommit
    }
    aliases = @("plan", "ralplan", "deep-interview", "ralph", "team")
    installed_at = $installedAt
    updated_at = $installedAt
}

$metadataPath = Join-Path $skillsRoot "omx-native.install.json"
$metadata | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath $metadataPath -Encoding utf8NoBOM

Write-Output "Installed omx-native aliases into $skillsRoot"
Write-Output "Metadata: $metadataPath"
Write-Output "Version: $pluginVersion"
if ($describeRef) {
    Write-Output "Git ref: $describeRef"
}
Write-Output "Restart Codex to pick up the new skills."
