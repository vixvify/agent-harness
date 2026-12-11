#Requires -Version 5.1
[CmdletBinding(SupportsShouldProcess)]
param(
    [string]$CodexHome = $(if ($env:CODEX_HOME) { $env:CODEX_HOME } else { Join-Path $HOME '.codex' }),
    [string]$UserSkillsRoot = (Join-Path $HOME '.agents/skills'),
    [string]$CodexCommand = 'codex',
    [switch]$SkipConfig,
    [switch]$Update,
    [ValidatePattern('^\d{8}-\d{6}-[a-f0-9]{8}$')][string]$RollbackRun
)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$CodexHome = [IO.Path]::GetFullPath($ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($CodexHome))
$UserSkillsRoot = [IO.Path]::GetFullPath($ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($UserSkillsRoot))
$utf8 = New-Object System.Text.UTF8Encoding($false, $true)
$stateId = 'codex/harness-state.json'
$queue = New-Object 'System.Collections.Generic.List[object]'
$baseline = @{}
$newBaseline = @{}
$conflicts = New-Object 'System.Collections.Generic.List[string]'
. (Join-Path $PSScriptRoot 'Global-Transaction.ps1')

function Read-State {
    $path = Resolve-Target $stateId
    if (!(Test-Path -LiteralPath $path)) { return }
    $state = Get-Content -LiteralPath $path -Raw -Encoding UTF8 | ConvertFrom-Json
    if ($state.version -ne 1 -or $state.skillsRoot -ne $UserSkillsRoot -or $null -eq $state.hashes) {
        throw 'Unrecognized harness-state.json or a different skills root. Review the selected roots before changing files.'
    }
    foreach ($property in $state.hashes.PSObject.Properties) {
        if ($property.Value -notmatch '^[A-Fa-f0-9]{64}$') { throw 'Invalid hash in harness-state.json.' }
        $baseline[$property.Name] = $property.Value
        $newBaseline[$property.Name] = $property.Value
    }
}

function Report-Conflict([string]$Id, [string]$Reason) {
    $conflicts.Add($Id)
    Write-Warning "Conflict: $Id ($Reason). Preserved."
}

# Compare only owned bytes (the marked block for instructions, the whole file for payloads).
function Compare-Owned([string]$Id, [string]$Local, [string]$Incoming) {
    if ($Incoming -eq $Local) {
        $newBaseline[$Id] = $Incoming
        return $false
    }
    if ($baseline.ContainsKey($Id)) {
        if ($baseline[$Id] -ne $Local) { Report-Conflict $Id 'local edit or deletion'; return $false }
        if (!$Update) { Write-Host "Update available: $Id (use -Update)"; return $false }
    } elseif ($Local) { Report-Conflict $Id 'different existing content with no baseline'; return $false }
    $newBaseline[$Id] = $Incoming
    return $true
}

function Plan-Policy {
    $override = Resolve-Target 'codex/AGENTS.override.md'
    $id = if ((Read-Text $override).Trim()) { 'codex/AGENTS.override.md' } else { 'codex/AGENTS.md' }
    $path = Resolve-Target $id
    $local = Read-Text $path
    $original = Get-TextHashIfPresent $path $local
    $start = '<!-- agent-harness:begin -->'
    $end = '<!-- agent-harness:end -->'
    $body = (Read-Text (Join-Path $root 'global/AGENTS.md')).TrimStart([char]0xFEFF).TrimEnd()
    if (!$body -or $body.Contains($start) -or $body.Contains($end)) { throw 'Expected a nonempty global policy without harness markers.' }
    $block = "$start`r`n$body`r`n$end"
    $a = $local.IndexOf($start, [StringComparison]::Ordinal)
    $b = $local.IndexOf($end, [StringComparison]::Ordinal)
    if ($a -eq -1 -and $b -eq -1) {
        $old = ''
        $merged = "$local`r`n`r`n$block`r`n"
    } elseif ($a -lt 0 -or $b -lt $a -or $a -ne $local.LastIndexOf($start,[StringComparison]::Ordinal) -or $b -ne $local.LastIndexOf($end,[StringComparison]::Ordinal)) {
        throw 'Incomplete, repeated or out-of-order harness markers. Review the active policy before continuing.'
    } else {
        $suffix = $b + $end.Length
        $old = Get-BytesHash ($utf8.GetBytes($local.Substring($a, $suffix - $a)))
        $merged = $local.Substring(0,$a) + $block + $local.Substring($suffix)
    }
    if (Compare-Owned $id $old (Get-BytesHash ($utf8.GetBytes($block)))) {
        Add-PlannedChange $id $original ($utf8.GetBytes($merged))
    }
}

function Plan-Payload([IO.FileInfo]$Source, [string]$Id) {
    Assert-SafePath $Source.FullName
    $target = Resolve-Target $Id
    if (Test-Path -LiteralPath $target -PathType Container) { Report-Conflict $Id 'target is a directory'; return }
    $original = Get-CurrentHash $target
    $bytes = [IO.File]::ReadAllBytes($Source.FullName)
    if (Compare-Owned $Id $original (Get-BytesHash $bytes)) { Add-PlannedChange $Id $original $bytes }
}

function Plan-Install {
    Read-State
    Plan-Policy
    foreach ($dir in Get-ChildItem -LiteralPath (Join-Path $root 'global/skills') -Directory) {
        Assert-SafePath $dir.FullName
        if (Test-Path -LiteralPath (Join-Path $CodexHome ('skills/' + $dir.Name))) {
            Write-Host "Legacy skill folder preserved: $($dir.Name)"
            continue
        }
        foreach ($file in Get-ChildItem -LiteralPath $dir.FullName -File -Force -Recurse) {
            $relative = $file.FullName.Substring($dir.FullName.Length + 1).Replace('\','/')
            Plan-Payload $file "skills/$($dir.Name)/$relative"
        }
    }
    foreach ($file in Get-ChildItem -LiteralPath (Join-Path $root 'global/agents') -Filter '*.toml' -File) {
        Plan-Payload $file ('codex/agents/' + $file.Name)
    }
    foreach ($id in ($baseline.Keys | Sort-Object)) {
        if ($id -like 'skills/*') {
            $sourcePath = Join-Path $root ('global/' + $id)
        } elseif ($id -like 'codex/agents/*') {
            $sourcePath = Join-Path $root ('global/' + $id.Substring(6))
        } else { continue }
        # Validate stored identifiers before treating them as paths.
        $null = Resolve-Target $id
        if (!(Test-Path -LiteralPath $sourcePath -PathType Leaf)) {
            Write-Host "Removed from repository: $id. Local state preserved; review before retirement."
        }
    }
    $id = 'codex/config.toml'
    if (!$SkipConfig -and !$baseline.ContainsKey($id)) {
        $path = Resolve-Target $id
        $prior = Read-Text $path
        if ($prior -match '(?i)\bagents\b') { Write-Host 'Existing agent configuration preserved.' }
        else {
            $fragment = (Read-Text (Join-Path $root 'config/agent-limits.toml.example')).TrimEnd()
            if (!$fragment) { throw 'Missing agent limits fragment.' }
            $bytes = $utf8.GetBytes("$prior`r`n`r`n$fragment`r`n")
            Add-PlannedChange $id (Get-TextHashIfPresent $path $prior) $bytes
            $newBaseline[$id] = Get-BytesHash $bytes
        }
    }
    $hashes = [ordered]@{}
    foreach ($key in ($newBaseline.Keys | Sort-Object)) { $hashes[$key] = $newBaseline[$key] }
    $state = [ordered]@{version=1; skillsRoot=$UserSkillsRoot; hashes=$hashes}
    $stateBytes = $utf8.GetBytes(($state | ConvertTo-Json -Depth 4))
    $oldState = Get-CurrentHash (Resolve-Target $stateId)
    if ((Get-BytesHash $stateBytes) -ne $oldState) { Add-PlannedChange $stateId $oldState $stateBytes }
}

function Plan-Rollback {
    $source = Join-Path $CodexHome "harness-backups/$RollbackRun"
    $receiptPath = Join-Path $source 'receipt.json'
    Assert-SafePath $receiptPath
    $receipt = Get-Content -LiteralPath $receiptPath -Encoding UTF8 -Raw | ConvertFrom-Json
    if ($receipt.version -ne 1 -or $receipt.skillsRoot -ne $UserSkillsRoot -or $receipt.codexHome -ne $CodexHome -or !$receipt.files) {
        throw 'The backup receipt does not identify this installation.'
    }
    foreach ($entry in $receipt.files) {
        $path = Resolve-Target $entry.id
        foreach ($hash in @($entry.before, $entry.after)) {
            if ($null -ne $hash -and $hash -cnotmatch '^[0-9A-F]{64}$') { throw 'Invalid backup hash.' }
        }
        $current = Get-CurrentHash $path
        if ($current -eq $entry.before) { continue }
        if ($current -ne $entry.after) { throw "Rollback conflict: $($entry.id) changed since this run. Nothing applied." }
        $bytes = $null
        if ($entry.before) {
            $saved = Join-Path $source $entry.id
            Assert-SafePath $saved
            $bytes = [IO.File]::ReadAllBytes($saved)
            if ((Get-BytesHash $bytes) -ne $entry.before) { throw "Backup verification failed: $($entry.id)" }
        }
        Add-PlannedChange $entry.id $current $bytes
    }
}

if ($RollbackRun -and ($Update -or $SkipConfig)) { throw 'Use -RollbackRun without -Update or -SkipConfig.' }
Assert-SafePath $CodexHome
Assert-SafePath $UserSkillsRoot
$cli = (Get-Command $CodexCommand -CommandType Application,ExternalScript -ErrorAction Stop | Select-Object -First 1).Source
# Lock both roots while reading ownership state and writing. A preview needs no files or CLI side effects.
$locks = @()
try {
    foreach ($lockRoot in @($CodexHome,$UserSkillsRoot) | Sort-Object -Unique) {
        $lockHash = Get-BytesHash ($utf8.GetBytes($lockRoot.TrimEnd('\','/').ToUpperInvariant()))
        $mutex = New-Object Threading.Mutex($false, ('AgentHarness-' + $lockHash))
        try { $acquired = $mutex.WaitOne(0) } catch [Threading.AbandonedMutexException] { $acquired = $true }
        if (!$acquired) { $mutex.Dispose(); throw 'Another harness command is using the selected roots. Retry after it finishes.' }
        $locks += $mutex
    }
    if ($RollbackRun) { Plan-Rollback } else { Plan-Install }
    if (!$queue.Count) { Write-Host 'No file changes are needed.'; return }
    foreach ($item in $queue) { Write-Host "Planned: $($item.Target)" }
    if (!$PSCmdlet.ShouldProcess("$CodexHome and $UserSkillsRoot", "Apply $($queue.Count) changes after verified backup")) { return }
    Invoke-Transaction
} finally {
    foreach ($mutex in $locks) { $mutex.ReleaseMutex(); $mutex.Dispose() }
}
