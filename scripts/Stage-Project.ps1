#Requires -Version 5.1
[CmdletBinding(SupportsShouldProcess)]
param(
    [Parameter(Mandatory)][ValidateSet('base','nextjs','nestjs','express','go','python','ml-ai','fullstack-monorepo')][string]$Stack,
    [Parameter(Mandatory)][string]$Destination
)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$base = Split-Path $PSScriptRoot -Parent
$source = Join-Path $base ('templates/' + $Stack)
$target = [IO.Path]::GetFullPath($ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($Destination))
# Empty directories only. For an existing project, stage elsewhere and merge reviewed docs manually.
$p = $target
while ($p) {
    if (Test-Path -LiteralPath $p) {
        if ((Get-Item -LiteralPath $p -Force).Attributes -band [IO.FileAttributes]::ReparsePoint) {
            throw "Refusing a symlink or junction: $p"
        }
    }
    $next = Split-Path -Path $p -Parent
    if (!$next -or $p -eq $next) { break }
    $p = $next
}
if (Test-Path -LiteralPath $target) {
    if (!(Test-Path -LiteralPath $target -PathType Container) -or @(Get-ChildItem -LiteralPath $target -Force).Count) {
        throw "Use a new or empty staging directory. Existing projects are never overwritten: $target"
    }
}
$files = @(Get-ChildItem -LiteralPath $source -File -Force -Recurse)
if (!$files -or !(Test-Path -LiteralPath (Join-Path $source 'AGENTS.md') -PathType Leaf)) {
    throw "Incomplete template: $Stack"
}
if (!$PSCmdlet.ShouldProcess($target, "Stage $Stack ($($files.Count) files)")) { return }
[void][IO.Directory]::CreateDirectory($target)
foreach ($file in $files) {
    $relative = $file.FullName.Substring($source.Length + 1)
    $out = Join-Path $target $relative
    [void][IO.Directory]::CreateDirectory((Split-Path -Path $out -Parent))
    [IO.File]::Copy($file.FullName, $out, $false)
}
Write-Host "Staged $Stack at $target. Review and ground the template before adopting it."
