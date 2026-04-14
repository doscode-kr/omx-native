param(
    [string]$RepoPath,
    [string]$SkillsHome,
    [string]$Ref,
    [switch]$SkipGitPull,
    [switch]$Force
)

$ErrorActionPreference = "Stop"

function Resolve-RepositoryPath {
    param([string]$InputPath)

    if ($InputPath) {
        return (Resolve-Path $InputPath).Path
    }

    return (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
}

$repoRoot = Resolve-RepositoryPath -InputPath $RepoPath

if (-not $SkipGitPull) {
    & git -C $repoRoot fetch --tags --prune
    if ($LASTEXITCODE -ne 0) {
        throw "git fetch failed for $repoRoot"
    }

    $shouldPull = $true
    if ($Ref) {
        & git -C $repoRoot checkout $Ref
        if ($LASTEXITCODE -ne 0) {
            throw "git checkout failed for ref $Ref"
        }

        & git -C $repoRoot symbolic-ref --quiet --short HEAD *> $null
        if ($LASTEXITCODE -ne 0) {
            $shouldPull = $false
        }
    }

    if ($shouldPull) {
        & git -C $repoRoot pull --ff-only
        if ($LASTEXITCODE -ne 0) {
            throw "git pull failed for $repoRoot"
        }
    }
}

$installScript = Join-Path $PSScriptRoot "install-home-skills.ps1"
$arguments = @{
    RepoPath = $repoRoot
}

if ($SkillsHome) {
    $arguments.SkillsHome = $SkillsHome
}

if ($Force) {
    $arguments.Force = $true
}

& $installScript @arguments
if ($LASTEXITCODE -ne 0) {
    throw "install-home-skills.ps1 failed"
}
