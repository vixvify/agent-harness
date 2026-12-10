#Requires -Version 5.1
[CmdletBinding()]
param([string]$CodexCommand = 'codex')
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
$root = Split-Path $PSScriptRoot -Parent
$tempRoot = Join-Path ([IO.Path]::GetTempPath()) ('agent-harness-test-' + [Guid]::NewGuid().ToString('N'))
[void][IO.Directory]::CreateDirectory($tempRoot)
function Assert-True([bool]$Condition, [string]$Detail) { if (!$Condition) { throw $Detail } }
try {
    $homeDir = Join-Path $tempRoot 'codex-home'
    $skills = Join-Path $tempRoot 'skills'
    [void][IO.Directory]::CreateDirectory($homeDir)
    $config = Join-Path $homeDir 'config.toml'
    $override = Join-Path $homeDir 'AGENTS.override.md'
    $initial = "# fixture`nproject_doc_max_bytes = 32768`n"
    [IO.File]::WriteAllText($config, $initial)
    [IO.File]::WriteAllText($override, "# Existing policy`n")
    $install = Join-Path $root 'scripts/Install-Global.ps1'
    & $install -CodexHome $homeDir -UserSkillsRoot $skills -CodexCommand $CodexCommand -WhatIf
    Assert-True (!(Test-Path -LiteralPath $skills)) 'Preview wrote files.'
    & $install -CodexHome $homeDir -UserSkillsRoot $skills -CodexCommand $CodexCommand
    Assert-True (([IO.File]::ReadAllText($config)).StartsWith($initial)) 'Configuration prefix was modified.'
    Assert-True (([IO.File]::ReadAllText($override)).StartsWith("# Existing policy`n")) 'Override prefix was modified.'
    Assert-True (@(Get-ChildItem -LiteralPath $skills -Directory).Count -eq 11) 'Expected eleven skills.'
    Assert-True (@(Get-ChildItem -LiteralPath (Join-Path $homeDir 'agents') -File).Count -eq 8) 'Expected eight agents.'
    $backups = @(Get-ChildItem -LiteralPath (Join-Path $homeDir 'harness-backups') -Directory)
    Assert-True ($backups.Count -eq 1) 'Expected one verified backup.'
    Assert-True (([IO.File]::ReadAllText((Join-Path $backups[0].FullName 'codex/config.toml'))) -eq $initial) 'Backup was not byte-equivalent.'
    $configHash = (Get-FileHash -LiteralPath $config).Hash
    $overrideHash = (Get-FileHash -LiteralPath $override).Hash
    & $install -CodexHome $homeDir -UserSkillsRoot $skills -CodexCommand $CodexCommand
    Assert-True ((Get-FileHash -LiteralPath $config).Hash -eq $configHash) 'Repeat changed config.'
    Assert-True ((Get-FileHash -LiteralPath $override).Hash -eq $overrideHash) 'Repeat changed override.'
    foreach ($stack in @('base','nextjs','nestjs','express','go','python','ml-ai','fullstack-monorepo')) {
        $target = Join-Path $tempRoot $stack
        & (Join-Path $root 'scripts/Stage-Project.ps1') -Stack $stack -Destination $target
        Assert-True (Test-Path -LiteralPath (Join-Path $target 'AGENTS.md') -PathType Leaf) "Missing AGENTS.md for $stack"
        $refused = $false
        try { & (Join-Path $root 'scripts/Stage-Project.ps1') -Stack $stack -Destination $target }
        catch { $refused = $_.Exception.Message -like 'Use a new or empty staging directory*' }
        Assert-True $refused "Overwrite was not refused for $stack"
    }
    Write-Host 'PASS: preview, backups, install, idempotence, and staging/refusal for all 8 overlays.'
} finally {
    # Only the unique temporary test directory is removed; no project or Git repo is created here.
    Remove-Item -LiteralPath $tempRoot -Recurse -Force
}
