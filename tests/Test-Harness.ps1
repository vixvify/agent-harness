#Requires -Version 5.1
[CmdletBinding(DefaultParameterSetName='InstalledCli')]
param(
    [Parameter(ParameterSetName='InstalledCli')][string]$CodexCommand = 'codex',
    [Parameter(Mandatory,ParameterSetName='FixtureCli')][switch]$UseFixtureCli,
    [string]$PythonCommand
)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$tempBase = [IO.Path]::GetFullPath([IO.Path]::GetTempPath()).TrimEnd('\','/')
$tempRoot = Join-Path $tempBase ('agent-harness-test-' + [Guid]::NewGuid().ToString('N'))
$previousHome = $env:CODEX_HOME

function Assert-True([bool]$Condition, [string]$Detail) { if (!$Condition) { throw $Detail } }

function Get-FileMap([string]$Directory, [string]$Prefix = '', [string]$Filter = '*') {
    $map = @{}
    foreach ($file in Get-ChildItem -LiteralPath $Directory -Recurse -Force -File -Filter $Filter) {
        $name = $Prefix + $file.FullName.Substring($Directory.Length + 1).Replace('\','/')
        $map[$name] = (Get-FileHash -Algorithm SHA256 -LiteralPath $file.FullName).Hash
    }
    return $map
}
function Assert-SameFiles($Expected, $Actual, [string]$Scope) {
    Assert-True ($Expected.Count -eq $Actual.Count) "Unexpected file count in $Scope. Expected $($Expected.Count), found $($Actual.Count)."
    foreach ($name in $Expected.Keys) {
        Assert-True ($Expected[$name] -eq $Actual[$name]) "Missing or changed file in $Scope - $name"
    }
}

try {
    $homeDir = Join-Path $tempRoot 'codex-home'
    $env:CODEX_HOME = $homeDir
    $skills = Join-Path $tempRoot 'skills'
    $overlays = Join-Path $tempRoot 'overlays'
    [void][IO.Directory]::CreateDirectory($homeDir)
    if ($UseFixtureCli) {
        $CodexCommand = Join-Path $tempRoot 'fixture-cli.ps1'
        @'
if ($args.Count -eq 1 -and $args[0] -eq '--version') { Write-Output 'harness-test-stub'; exit 0 }
if ($args.Count -eq 2 -and $args[0] -eq 'features' -and $args[1] -eq 'list') { exit 0 }
exit 2
'@ | Set-Content -LiteralPath $CodexCommand -Encoding Ascii
    }
    $config = Join-Path $homeDir 'config.toml'
    $override = Join-Path $homeDir 'AGENTS.override.md'
    $initial = "# fixture`nproject_doc_max_bytes = 32768`n"
    $prefix = "# Existing policy`n"
    [IO.File]::WriteAllText($config, $initial)
    [IO.File]::WriteAllText($override, $prefix)
    $originalConfigHash = (Get-FileHash -LiteralPath $config).Hash
    $originalOverrideHash = (Get-FileHash -LiteralPath $override).Hash
    $install = Join-Path $root 'scripts/Install-Global.ps1'
    $arguments = @{ CodexHome = $homeDir; UserSkillsRoot = $skills; CodexCommand = $CodexCommand }
    & $install @arguments -WhatIf
    Assert-True (!(Test-Path -LiteralPath $skills)) 'Preview created personal skills.'
    Assert-True (!(Test-Path -LiteralPath (Join-Path $homeDir 'agents'))) 'Preview created agents.'
    Assert-True (!(Test-Path -LiteralPath (Join-Path $homeDir 'harness-backups'))) 'Preview created backups.'
    Assert-True ((Get-FileHash -LiteralPath $config).Hash -eq $originalConfigHash) 'Preview changed config.'
    Assert-True ((Get-FileHash -LiteralPath $override).Hash -eq $originalOverrideHash) 'Preview changed instructions.'

    & $install @arguments
    Assert-True (([IO.File]::ReadAllText($config)).StartsWith($initial)) 'Configuration prefix changed.'
    $policy = [IO.File]::ReadAllText($override)
    Assert-True ($policy.StartsWith($prefix)) 'Override prefix changed.'
    Assert-True ($policy.Contains(([IO.File]::ReadAllText((Join-Path $root 'global/AGENTS.md'))).TrimEnd())) 'Override lacks the harness instructions.'
    $expectedSkills = Get-FileMap (Join-Path $root 'global/skills')
    $expectedAgents = Get-FileMap (Join-Path $root 'global/agents') '' '*.toml'
    $agents = Join-Path $homeDir 'agents'
    Assert-SameFiles $expectedSkills (Get-FileMap $skills) 'installed personal skills'
    Assert-SameFiles $expectedAgents (Get-FileMap $agents) 'installed personal agents'
    $backupDir = Join-Path $homeDir 'harness-backups'
    $backups = @(Get-ChildItem -LiteralPath $backupDir -Directory)
    Assert-True ($backups.Count -eq 1) 'Expected one verified backup run.'
    $savedConfig = Join-Path $backups[0].FullName 'codex/config.toml'
    $savedOverride = Join-Path $backups[0].FullName 'codex/AGENTS.override.md'
    Assert-True ((Get-FileHash -LiteralPath $savedConfig).Hash -eq $originalConfigHash) 'Original config backup differs.'
    Assert-True ((Get-FileHash -LiteralPath $savedOverride).Hash -eq $originalOverrideHash) 'Original override backup differs.'
    $originalBackups = Get-FileMap $backupDir
    $configHash = (Get-FileHash -LiteralPath $config).Hash
    $overrideHash = (Get-FileHash -LiteralPath $override).Hash
    & $install @arguments
    Assert-True ((Get-FileHash -LiteralPath $config).Hash -eq $configHash) 'Repeat changed config.'
    Assert-True ((Get-FileHash -LiteralPath $override).Hash -eq $overrideHash) 'Repeat changed override.'
    Assert-SameFiles $originalBackups (Get-FileMap $backupDir) 'backups after repeat'
    Assert-SameFiles $expectedSkills (Get-FileMap $skills) 'skills after repeat'
    Assert-SameFiles $expectedAgents (Get-FileMap $agents) 'agents after repeat'

    $stage = Join-Path $root 'scripts/Stage-Project.ps1'
    $stacks = @(Get-ChildItem -LiteralPath (Join-Path $root 'templates') -Directory)
    Assert-True ($stacks.Count -gt 0) 'Expected a template catalog.'
    $sharedDocs = Get-FileMap (Join-Path $root 'shared/docs') 'docs/'
    $webFiles = Get-FileMap (Join-Path $root 'shared/web')
    foreach ($stack in $stacks) {
        $target = Join-Path $overlays $stack.Name
        $expected = (Get-FileMap $stack.FullName) + $sharedDocs
        if ($stack.Name -in @('nextjs','nestjs','express','elysia','fullstack-monorepo')) {
            $expected += $webFiles
        }
        & $stage -Stack $stack.Name -Destination $target -WhatIf
        Assert-True (!(Test-Path -LiteralPath $target)) "Staging preview created $target."
        & $stage -Stack $stack.Name -Destination $target
        Assert-SameFiles $expected (Get-FileMap $target) "staged $($stack.Name)"
        $refused = $false
        try { & $stage -Stack $stack.Name -Destination $target }
        catch { $refused = $_.Exception.Message -like 'Use a new or empty staging directory*' }
        Assert-True $refused "Overwrite was not refused for $($stack.Name)."
        Assert-SameFiles $expected (Get-FileMap $target) "preserved $($stack.Name)"
    }
    $optional = Join-Path $overlays 'go-with-web-auth'
    & $stage -Stack go -IncludeWebAuth -Destination $optional
    $expected = (Get-FileMap (Join-Path $root 'templates/go')) + $sharedDocs + $webFiles
    Assert-SameFiles $expected (Get-FileMap $optional) 'opt-in web auth'

    if ($PythonCommand) {
        & $PythonCommand (Join-Path $PSScriptRoot 'validate_harness.py') --staged-root $overlays
        if ($LASTEXITCODE -ne 0) { throw 'Structural validation failed.' }
    }
    $mode = if ($UseFixtureCli) { 'offline CLI fixture' } else { 'selected Codex CLI' }
    Write-Host "PASS: preview, backups, install, idempotence and $($stacks.Count) staged templates using $mode."
} finally {
    $env:CODEX_HOME = $previousHome
    $absolute = [IO.Path]::GetFullPath($tempRoot)
    if ([IO.Path]::GetDirectoryName($absolute) -ne $tempBase -or
        [IO.Path]::GetFileName($absolute) -notmatch '^agent-harness-test-[0-9a-f]{32}$') {
        throw 'Refusing to clean an unexpected fixture path.'
    }
    if (Test-Path -LiteralPath $absolute) { Remove-Item -LiteralPath $absolute -Recurse -Force }
}
