#Requires -Version 5.1
[CmdletBinding(SupportsShouldProcess)]
param(
    [string]$CodexHome = $(if ($env:CODEX_HOME) { $env:CODEX_HOME } else { Join-Path $HOME '.codex' }),
    [string]$UserSkillsRoot = (Join-Path $HOME '.agents/skills'),
    [string]$CodexCommand = 'codex',
    [switch]$SkipConfig
)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$CodexHome = [IO.Path]::GetFullPath($CodexHome)
$UserSkillsRoot = [IO.Path]::GetFullPath($UserSkillsRoot)
$utf8 = New-Object System.Text.UTF8Encoding($false, $true)
$cli = (Get-Command $CodexCommand -CommandType Application,ExternalScript -ErrorAction Stop).Source
$config = Join-Path $CodexHome 'config.toml'
$backup = Join-Path $CodexHome ('harness-backups/' + [DateTime]::UtcNow.ToString('yyyyMMdd-HHmmss') + '-' + [Guid]::NewGuid().ToString('N').Substring(0,8))
$queue = New-Object 'System.Collections.Generic.List[object]'
$applied = New-Object 'System.Collections.Generic.List[object]'
$notes = New-Object 'System.Collections.Generic.List[string]'

function Assert-SafePath([string]$Path) {
    $part = $Path
    while ($part) {
        if (Test-Path -LiteralPath $part) {
            if ((Get-Item -LiteralPath $part -Force).Attributes -band [IO.FileAttributes]::ReparsePoint) {
                throw "Refusing a symlink or junction: $part"
            }
        }
        $parent = Split-Path -Path $part -Parent
        if (!$parent -or $parent -eq $part) { break }
        $part = $parent
    }
}
function Read-Utf8([string]$Path) {
    if (!(Test-Path -LiteralPath $Path)) { return '' }
    if (!(Test-Path -LiteralPath $Path -PathType Leaf)) { throw "Expected a file: $Path" }
    $bytes = [IO.File]::ReadAllBytes($Path)
    $value = $utf8.GetString($bytes)
    if ($value.IndexOf([char]0) -ge 0) { throw "Expected UTF-8 text: $Path" }
    return $value.TrimStart([char]0xFEFF)
}
function Add-Change([string]$Target, [string]$Id, [byte[]]$Bytes) {
    Assert-SafePath $Target
    $exists = Test-Path -LiteralPath $Target -PathType Leaf
    if ((Test-Path -LiteralPath $Target) -and !$exists) { throw "Expected a file: $Target" }
    $old = if ($exists) { (Get-FileHash -LiteralPath $Target -Algorithm SHA256).Hash } else { $null }
    $queue.Add([pscustomobject]@{ Target = $Target; Id = $Id; Bytes = $Bytes; OldHash = $old })
}
function Add-Suffix([string]$Target, [string]$Id, [string]$Suffix) {
    [byte[]]$existing = @()
    if (Test-Path -LiteralPath $Target -PathType Leaf) { $existing = [IO.File]::ReadAllBytes($Target) }
    [byte[]]$bytes = $existing + $utf8.GetBytes($Suffix)
    Add-Change $Target $Id $bytes
}
function Add-Payload([IO.FileInfo]$File, [string]$Target, [string]$Id) {
    Assert-SafePath $Target
    if (Test-Path -LiteralPath $Target) {
        if ((Test-Path -LiteralPath $Target -PathType Leaf) -and
            (Get-FileHash -LiteralPath $Target -Algorithm SHA256).Hash -eq (Get-FileHash -LiteralPath $File.FullName -Algorithm SHA256).Hash) {
            $notes.Add("Already installed: $Id")
        } else { $notes.Add("Preserved existing file; needs manual reconciliation: $Id") }
        return
    }
    Add-Change $Target $Id ([IO.File]::ReadAllBytes($File.FullName))
}
function Confirm-Config {
    # Do not show native output: an existing config error could include a private value.
    $previous = $env:CODEX_HOME
    try {
        $env:CODEX_HOME = $CodexHome
        Push-Location ([IO.Path]::GetTempPath())
        try {
            $oldPreference = $ErrorActionPreference
            $ErrorActionPreference = 'Continue'
            & $cli features list *> $null
            $result = $LASTEXITCODE
            $ErrorActionPreference = $oldPreference
            if ($result -ne 0) { throw 'Codex features list did not accept the selected configuration. No private output was printed.' }
        } finally { Pop-Location }
    } finally { $env:CODEX_HOME = $previous }
}

Assert-SafePath $CodexHome
Assert-SafePath $UserSkillsRoot
Assert-SafePath $config
Assert-SafePath $backup
$version = & $cli --version
if ($LASTEXITCODE -ne 0 -or !$version) { throw 'Could not identify the installed Codex CLI.' }
Write-Host "Codex: $version"
$override = Join-Path $CodexHome 'AGENTS.override.md'
$global = Join-Path $CodexHome 'AGENTS.md'
foreach ($policy in @($override,$global)) { Assert-SafePath $policy }
$instructions = if ((Read-Utf8 $override).Trim()) { $override } else { $global }
$prior = Read-Utf8 $instructions
$start = '<!-- agent-harness:begin -->'
$end = '<!-- agent-harness:end -->'
if (!$prior.Contains($start) -and !$prior.Contains($end)) {
    $body = Read-Utf8 (Join-Path $root 'global/AGENTS.md')
    if (!$body.Trim()) { throw 'Global AGENTS.md payload is missing or empty.' }
    # Existing instruction files keep their original bytes and precedence.
    Add-Suffix $instructions ('codex/' + (Split-Path $instructions -Leaf)) ("`r`n`r`n$start`r`n" + $body.TrimEnd() + "`r`n$end`r`n")
} elseif (!$prior.Contains($start) -or !$prior.Contains($end)) {
    throw 'Incomplete harness instruction block; inspect the active file before continuing.'
} else { $notes.Add('Existing harness policy block preserved; reconcile manually when updating.') }

foreach ($dir in Get-ChildItem -LiteralPath (Join-Path $root 'global/skills') -Directory) {
    $skillDirectory = Join-Path $UserSkillsRoot $dir.Name
    $legacyDirectory = Join-Path $CodexHome ('skills/' + $dir.Name)
    if (Test-Path -LiteralPath $legacyDirectory) {
        $notes.Add("Legacy skill folder already exists; skipped to avoid duplicates: $($dir.Name)")
        continue
    }
    foreach ($file in Get-ChildItem -LiteralPath $dir.FullName -File -Force -Recurse) {
        $relative = $file.FullName.Substring($dir.FullName.Length + 1)
        Add-Payload $file (Join-Path $skillDirectory $relative) "skills/$($dir.Name)/$relative"
    }
}
foreach ($file in Get-ChildItem -LiteralPath (Join-Path $root 'global/agents') -Filter '*.toml' -File) {
    Add-Payload $file (Join-Path $CodexHome ('agents/' + $file.Name)) ('codex/agents/' + $file.Name)
}

if (!$SkipConfig) {
    $configContent = Read-Utf8 $config
    if ($configContent -match '(?i)\bagents\b') {
        $notes.Add('Existing config may already define agents. Preserved it; review config/agent-limits.toml.example manually.')
    } else {
        $fragment = Read-Utf8 (Join-Path $root 'config/agent-limits.toml.example')
        Add-Suffix $config 'codex/config.toml' ("`r`n`r`n" + $fragment.TrimEnd() + "`r`n")
    }
}
foreach ($n in $notes) { Write-Host $n }
if ($queue.Count -eq 0) { Write-Host 'No file changes are needed.'; return }
$queue | ForEach-Object { Write-Host "Planned: $($_.Target)" }
if (!$PSCmdlet.ShouldProcess("$CodexHome and $UserSkillsRoot", "Apply $($queue.Count) changes after backup")) { return }

Confirm-Config
try {
    foreach ($item in $queue) {
        $present = Test-Path -LiteralPath $item.Target -PathType Leaf
        if ($present) {
            $hash = (Get-FileHash -LiteralPath $item.Target -Algorithm SHA256).Hash
            if ($hash -ne $item.OldHash) { throw "File changed during setup: $($item.Target)" }
            $saved = Join-Path $backup $item.Id
            [void][IO.Directory]::CreateDirectory((Split-Path -Path $saved -Parent))
            Copy-Item -LiteralPath $item.Target -Destination $saved
            if ((Get-FileHash -LiteralPath $saved -Algorithm SHA256).Hash -ne $hash) { throw "Backup verification failed: $($item.Id)" }
        } elseif ($item.OldHash) { throw "File disappeared during setup: $($item.Target)" }
    }
    foreach ($item in $queue) {
        Assert-SafePath $item.Target
        $actual = if (Test-Path -LiteralPath $item.Target -PathType Leaf) { (Get-FileHash -LiteralPath $item.Target -Algorithm SHA256).Hash } else { $null }
        if ($actual -ne $item.OldHash) { throw "File changed after backup: $($item.Target)" }
        [void][IO.Directory]::CreateDirectory((Split-Path -Path $item.Target -Parent))
        $temp = $item.Target + '.harness-tmp-' + [Guid]::NewGuid().ToString('N')
        try {
            [IO.File]::WriteAllBytes($temp, $item.Bytes)
            if ($item.OldHash) { [IO.File]::Replace($temp, $item.Target, [NullString]::Value) }
            else { [IO.File]::Move($temp, $item.Target) }
            $applied.Add($item)
        } finally { if (Test-Path -LiteralPath $temp -PathType Leaf) { Remove-Item -LiteralPath $temp } }
    }
    Confirm-Config
} catch {
    $failure = $_
    for ($i = $applied.Count - 1; $i -ge 0; $i--) {
        $item = $applied[$i]
        try {
            if ($item.OldHash) { Copy-Item -LiteralPath (Join-Path $backup $item.Id) -Destination $item.Target -Force }
            else { Remove-Item -LiteralPath $item.Target }
        } catch { Write-Warning "Manual rollback required for $($item.Target). Backup location: $backup" }
    }
    throw $failure
}
if (Test-Path -LiteralPath $backup) { Write-Host "Local backup: $backup (do not share or commit)" }
Write-Host "Applied $($applied.Count) file changes; Codex accepted the configuration. Restart Codex for discovery."
