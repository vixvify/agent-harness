#Requires -Version 5.1
[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$tempBase = [IO.Path]::GetFullPath([IO.Path]::GetTempPath()).TrimEnd('\', '/')
$tempRoot = Join-Path $tempBase ('agent-harness-sync-' + [Guid]::NewGuid().ToString('N'))
$previousHome = $env:CODEX_HOME

function Assert-True([bool]$Condition, [string]$Detail) {
    if (!$Condition) { throw $Detail }
}

function Get-InstalledSnapshot([switch]$IncludeBackups) {
    $snapshot = @{}
    foreach ($area in @($codexDir, $skillDir)) {
        foreach ($file in Get-ChildItem -LiteralPath $area -File -Force -Recurse) {
            $relative = $file.FullName.Substring($tempRoot.Length + 1).Replace('\', '/')
            if (!$IncludeBackups -and $relative.StartsWith('profile/harness-backups/')) { continue }
            $snapshot[$relative] = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        }
    }
    return $snapshot
}

function Assert-Snapshot($Expected, $Actual, [string]$Context) {
    Assert-True ($Expected.Count -eq $Actual.Count) "$Context changed the set of files."
    foreach ($name in $Expected.Keys) {
        Assert-True ($Expected[$name] -eq $Actual[$name]) "$Context changed $name."
    }
}

function Assert-Failure([scriptblock]$Action, [string]$MessagePattern) {
    try { & $Action } catch {
        if ($_.Exception.Message -like $MessagePattern) { return }
        throw
    }
    throw "Expected failure matching $MessagePattern"
}

try {
    $repo = Join-Path $tempRoot 'fixture'
    $fixtureScripts = Join-Path $repo 'scripts'
    $codexDir = Join-Path $tempRoot 'profile'
    $skillDir = Join-Path $tempRoot 'skills'
    $env:CODEX_HOME = $codexDir
    foreach ($path in @($fixtureScripts, $codexDir, $skillDir, (Join-Path $repo 'global/agents'),
                        (Join-Path $repo 'config'), (Join-Path $repo 'global/skills/widget'),
                        (Join-Path $repo 'global/skills/customized'))) {
        [void][IO.Directory]::CreateDirectory($path)
    }
    foreach ($scriptName in @('Install-Global.ps1', 'Global-Transaction.ps1')) {
        Copy-Item -LiteralPath (Join-Path $root "scripts/$scriptName") -Destination $fixtureScripts
    }
    Copy-Item -LiteralPath (Join-Path $root 'config/agent-limits.toml.example') -Destination (Join-Path $repo 'config')
    $install = Join-Path $fixtureScripts 'Install-Global.ps1'
    $cli = Join-Path $tempRoot 'fixture-cli.ps1'
    @'
if ($args.Count -eq 1 -and $args[0] -eq '--version') { Write-Output 'sync-test-stub'; exit 0 }
if ($args.Count -eq 2 -and $args[0] -eq 'features' -and $args[1] -eq 'list') {
    if (Test-Path -LiteralPath (Join-Path $PSScriptRoot 'skills/widget/reject-check.txt')) { exit 1 }
    exit 0
}
exit 2
'@ | Set-Content -LiteralPath $cli -Encoding Ascii
    $settings = @{ CodexHome = $codexDir; UserSkillsRoot = $skillDir; CodexCommand = $cli }
    $sourcePolicy = Join-Path $repo 'global/AGENTS.md'
    $sourceSkill = Join-Path $repo 'global/skills/widget/SKILL.md'
    $sourceCustom = Join-Path $repo 'global/skills/customized/SKILL.md'
    $installedSkill = Join-Path $skillDir 'widget/SKILL.md'
    $installedCustom = Join-Path $skillDir 'customized/SKILL.md'
    $policy = Join-Path $codexDir 'AGENTS.md'
    $backupRoot = Join-Path $codexDir 'harness-backups'
    [IO.File]::WriteAllText($sourcePolicy, 'Original fixture policy')
    [IO.File]::WriteAllText($sourceSkill, 'Widget version one')
    $retired = Join-Path $repo 'global/skills/widget/retired.txt'
    [IO.File]::WriteAllText($retired, 'Existing local copy')
    [IO.File]::WriteAllText($sourceCustom, 'Customizable version one')
    [IO.File]::WriteAllText($policy, 'User prefix')
    & $install @settings

    [IO.File]::AppendAllText($policy, 'User suffix')
    [IO.File]::WriteAllText($installedCustom, 'User-owned change')
    $beforeUpdate = Get-InstalledSnapshot
    $beforePreview = Get-InstalledSnapshot -IncludeBackups
    $priorRuns = @(Get-ChildItem -LiteralPath $backupRoot -Directory | Select-Object -ExpandProperty Name)
    [IO.File]::WriteAllText($sourcePolicy, 'Revised fixture policy')
    [IO.File]::WriteAllText($sourceSkill, 'Widget version two')
    [IO.File]::WriteAllText($sourceCustom, 'Upstream alternative')
    Remove-Item -LiteralPath $retired
    [IO.File]::WriteAllText((Join-Path $repo 'global/skills/widget/addition.txt'), 'New managed file')

    $preview = & $install @settings -Update -WhatIf 6>&1
    Assert-True (($preview -join ' ') -match 'Removed from repository: skills/widget/retired.txt') 'Missing retirement notice.'
    Assert-Snapshot $beforePreview (Get-InstalledSnapshot -IncludeBackups) 'Sync preview'
    & $install @settings -Update -WarningVariable syncWarnings
    Assert-True (($syncWarnings -join ' ') -match 'Conflict: skills/customized/SKILL.md') 'Expected a conflict report.'
    Assert-True ([IO.File]::ReadAllText($installedCustom) -eq 'User-owned change') 'Local edit was overwritten.'
    Assert-True ([IO.File]::ReadAllText($installedSkill) -eq 'Widget version two') 'Clean skill failed to update.'
    Assert-True ([IO.File]::ReadAllText((Join-Path $skillDir 'widget/retired.txt')) -eq 'Existing local copy') 'Retired local file changed.'
    Assert-True (Test-Path -LiteralPath (Join-Path $skillDir 'widget/addition.txt')) 'Missing managed addition.'
    $updatedPolicy = [IO.File]::ReadAllText($policy)
    Assert-True ($updatedPolicy.StartsWith('User prefix') -and $updatedPolicy.EndsWith('User suffix') -and
                 $updatedPolicy.Contains('Revised fixture policy')) 'Policy block merge lost content.'
    $updateRuns = @(Get-ChildItem -LiteralPath $backupRoot -Directory | Where-Object { $_.Name -notin $priorRuns })
    Assert-True ($updateRuns.Count -eq 1) 'Expected one sync receipt.'
    $run = $updateRuns[0].Name
    $savedSkill = Join-Path $updateRuns[0].FullName 'skills/widget/SKILL.md'
    Assert-True ((Get-FileHash -LiteralPath $savedSkill).Hash -eq $beforeUpdate['skills/widget/SKILL.md']) 'Saved skill hash differs.'
    $afterUpdate = Get-InstalledSnapshot -IncludeBackups
    & $install @settings -Update
    Assert-Snapshot $afterUpdate (Get-InstalledSnapshot -IncludeBackups) 'Repeat sync'

    [IO.File]::WriteAllText($installedSkill, 'User edit after update')
    $beforeRefusal = Get-InstalledSnapshot -IncludeBackups
    Assert-Failure { & $install @settings -RollbackRun $run } 'Rollback conflict:*'
    Assert-Snapshot $beforeRefusal (Get-InstalledSnapshot -IncludeBackups) 'Conflicted rollback'
    [IO.File]::Copy($sourceSkill, $installedSkill, $true)
    & $install @settings -RollbackRun $run -WhatIf
    Assert-Snapshot $afterUpdate (Get-InstalledSnapshot -IncludeBackups) 'Rollback preview'
    & $install @settings -RollbackRun $run
    Assert-Snapshot $beforeUpdate (Get-InstalledSnapshot) 'Explicit rollback'

    # The stub accepts preflight and refuses only after this newly managed file is written.
    [IO.File]::WriteAllText((Join-Path $repo 'global/skills/widget/reject-check.txt'), 'Failure trigger')
    Assert-Failure { & $install @settings -Update } 'Codex features list rejected*'
    Assert-Snapshot $beforeUpdate (Get-InstalledSnapshot) 'Automatic rollback'
    Write-Host 'PASS: sync preview, clean update, conflict preservation, idempotence and rollback.'
} finally {
    $env:CODEX_HOME = $previousHome
    $absolute = [IO.Path]::GetFullPath($tempRoot)
    if ([IO.Path]::GetDirectoryName($absolute) -ne $tempBase -or
        [IO.Path]::GetFileName($absolute) -notmatch '^agent-harness-sync-[0-9a-f]{32}$') {
        throw 'Refusing to clean an unexpected fixture path.'
    }
    if (Test-Path -LiteralPath $absolute) { Remove-Item -LiteralPath $absolute -Recurse -Force }
}

exit 0