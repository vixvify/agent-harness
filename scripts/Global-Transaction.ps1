# Internal transaction operations for Install-Global.ps1. All destinations derive from the selected roots.
function Assert-SafePath([string]$Path) {
    for ($part = $Path; $part; $part = Split-Path -Path $part -Parent) {
        $existing = Get-Item -LiteralPath $part -Force -ErrorAction SilentlyContinue
        if ($existing -and ($existing.Attributes -band [IO.FileAttributes]::ReparsePoint)) { throw "Refusing a symlink or junction: $part" }
        if ($part -eq [IO.Path]::GetPathRoot($part)) { break }
    }
}
function Resolve-Target([string]$Id) {
    $parts = $Id -split '/'
    foreach ($part in $parts) {
        if ($part -notmatch '^[\w.-][\w. -]*$' -or $part -match '[. ]$|^(CON|PRN|AUX|NUL|COM[1-9]|LPT[1-9])(\.|$)') {
            throw "Invalid managed relative path: $Id"
        }
    }
    if ($Id -cmatch '^skills/[a-z0-9][a-z0-9-]*/.+$') {
        $base = $UserSkillsRoot
        $relative = $Id.Substring(7)
    } elseif ($Id -cmatch '^codex/(AGENTS(\.override)?\.md|config\.toml|harness-state\.json|agents/[a-zA-Z0-9_-]+\.toml)$') {
        $base = $CodexHome
        $relative = $Id.Substring(6)
    } else { throw "Unsupported managed target: $Id" }
    $path = [IO.Path]::GetFullPath((Join-Path $base $relative))
    $prefix = $base.TrimEnd('\','/') + [IO.Path]::DirectorySeparatorChar
    if (!$path.StartsWith($prefix, [StringComparison]::OrdinalIgnoreCase)) { throw "Path outside selected root: $Id" }
    Assert-SafePath $path
    return $path
}
function Get-BytesHash([byte[]]$Bytes) {
    $sha = [Security.Cryptography.SHA256]::Create()
    try { return [BitConverter]::ToString($sha.ComputeHash($Bytes)).Replace('-','') }
    finally { $sha.Dispose() }
}
function Get-CurrentHash([string]$Path) {
    if (Test-Path -LiteralPath $Path -PathType Leaf) { return (Get-FileHash -LiteralPath $Path -Algorithm SHA256).Hash }
    if (Test-Path -LiteralPath $Path) { throw "Expected a file: $Path" }
    return $null
}
function Read-Text([string]$Path) {
    if (!(Test-Path -LiteralPath $Path)) { return '' }
    # Decode without stripping the BOM so merging a marked block preserves surrounding bytes.
    $value = $utf8.GetString([IO.File]::ReadAllBytes($Path))
    if ($value.Contains([char]0)) { throw "Expected UTF-8 text: $Path" }
    return $value
}
function Get-TextHashIfPresent([string]$Path, [string]$Text) {
    if (Test-Path -LiteralPath $Path -PathType Leaf) { return Get-BytesHash ($utf8.GetBytes($Text)) }
    return $null
}
function Add-PlannedChange([string]$Id, $Before, [byte[]]$Bytes) {
    $target = Resolve-Target $Id
    foreach ($item in $queue) { if ($item.Target -eq $target) { throw "Duplicate planned destination: $Id" } }
    $after = if ($null -ne $Bytes) { Get-BytesHash $Bytes } else { $null }
    $queue.Add([pscustomobject]@{ Id=$Id; Target=$target; Before=$Before; After=$after; Bytes=$Bytes })
}
function Set-TargetBytes([string]$Target, $Expected, [byte[]]$Bytes) {
    Assert-SafePath $Target
    if ((Get-CurrentHash $Target) -ne $Expected) { throw "File changed during transaction: $Target" }
    if ($null -eq $Bytes) { Remove-Item -LiteralPath $Target -ErrorAction Stop; return }
    [void][IO.Directory]::CreateDirectory((Split-Path -Parent $Target))
    $temp = $Target + '.harness-tmp-' + [Guid]::NewGuid().ToString('N')
    try {
        [IO.File]::WriteAllBytes($temp, $Bytes)
        if ($Expected) { [IO.File]::Replace($temp, $Target, [NullString]::Value) }
        else { [IO.File]::Move($temp, $Target) }
    } finally { if ([IO.File]::Exists($temp)) { Remove-Item -LiteralPath $temp } }
}
function Confirm-Config {
    $previous = $env:CODEX_HOME
    try {
        $env:CODEX_HOME = $CodexHome
        Push-Location ([IO.Path]::GetTempPath())
        try {
            $version = & $cli --version 2>$null
            if ($LASTEXITCODE -ne 0 -or !$version) { throw 'Could not identify the selected Codex CLI.' }
            $oldPreference = $ErrorActionPreference
            try {
                $ErrorActionPreference = 'Continue'
                & $cli features list *> $null
                $result = $LASTEXITCODE
            } finally { $ErrorActionPreference = $oldPreference }
            if ($result -ne 0) { throw 'Codex features list rejected the selected configuration. Private diagnostics were suppressed.' }
        } finally { Pop-Location }
    } finally { $env:CODEX_HOME = $previous }
}

function Invoke-Transaction {
    if (!$RollbackRun) { Confirm-Config }
    $run = [DateTime]::UtcNow.ToString('yyyyMMdd-HHmmss') + '-' + [Guid]::NewGuid().ToString('N').Substring(0,8)
    $backup = Join-Path $CodexHome "harness-backups/$run"
    Assert-SafePath $backup
    if (Test-Path -LiteralPath $backup) { throw 'Backup directory already exists. Retry the operation.' }
    [void][IO.Directory]::CreateDirectory($backup)
    $files = foreach ($item in $queue) {
        Assert-SafePath $item.Target
        if ((Get-CurrentHash $item.Target) -ne $item.Before) { throw "File changed before backup: $($item.Id)" }
        if ($item.Before) {
            $saved = Join-Path $backup $item.Id
            Assert-SafePath $saved
            [void][IO.Directory]::CreateDirectory((Split-Path -Parent $saved))
            [IO.File]::Copy($item.Target, $saved)
            if ((Get-CurrentHash $saved) -ne $item.Before) { throw "Backup verification failed: $($item.Id)" }
        }
        [ordered]@{id=$item.Id; before=$item.Before; after=$item.After}
    }
    $receipt = [ordered]@{version=1; codexHome=$CodexHome; skillsRoot=$UserSkillsRoot; files=@($files)}
    [IO.File]::WriteAllText((Join-Path $backup 'receipt.json'), ($receipt | ConvertTo-Json -Depth 5), $utf8)
    Write-Host "Local backup: $backup (private). Rollback run: $run"
    $applied = New-Object 'System.Collections.Generic.List[object]'
    try {
        foreach ($item in $queue) { Set-TargetBytes $item.Target $item.Before $item.Bytes; $applied.Add($item) }
        Confirm-Config
    } catch {
        $failure = $_
        for ($i = $applied.Count - 1; $i -ge 0; $i--) {
            $item = $applied[$i]
            try {
                $original = $null
                if ($item.Before) {
                    $saved = Join-Path $backup $item.Id
                    Assert-SafePath $saved
                    $original = [IO.File]::ReadAllBytes($saved)
                    if ((Get-BytesHash $original) -ne $item.Before) { throw 'Backup hash mismatch.' }
                }
                Set-TargetBytes $item.Target $item.After $original
            } catch { Write-Warning "Manual recovery required for $($item.Id). Inspect private backup: $backup" }
        }
        throw $failure
    }
    Write-Host "Applied $($applied.Count) file changes; Codex accepted the configuration. Restart Codex for discovery."
}
