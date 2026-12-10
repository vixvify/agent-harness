#Requires -Version 5.1
[CmdletBinding(SupportsShouldProcess)]
param(
    [Parameter(Mandatory)][ValidateSet('base','nextjs','nestjs','express','go','python','ml-ai','fullstack-monorepo')][string]$Stack,
    [Parameter(Mandatory)][string]$Destination,
    [switch]$IncludeWebAuth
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
if (!(Test-Path -LiteralPath (Join-Path $source 'AGENTS.md') -PathType Leaf)) {
    throw "Incomplete template: $Stack"
}
$layers = @(
    @{ Root = $source; Prefix = '' }
    @{ Root = Join-Path $base 'shared/docs'; Prefix = 'docs' }
)
if ($IncludeWebAuth -or $Stack -in @('nextjs', 'nestjs', 'express', 'fullstack-monorepo')) {
    $layers += @{ Root = Join-Path $base 'shared/web'; Prefix = '' }
}
# Discover collisions across all layers before creating the destination.
$files = @{}
foreach ($layer in $layers) {
    foreach ($file in Get-ChildItem -LiteralPath $layer.Root -File -Force -Recurse) {
        $relative = $file.FullName.Substring($layer.Root.Length + 1)
        if ($layer.Prefix) { $relative = Join-Path $layer.Prefix $relative }
        if ($files.ContainsKey($relative)) { throw "Conflicting template sources for $relative" }
        $files[$relative] = $file.FullName
    }
}
if (!$PSCmdlet.ShouldProcess($target, "Stage $Stack ($($files.Count) files)")) { return }
[void][IO.Directory]::CreateDirectory($target)
foreach ($relative in ($files.Keys | Sort-Object)) {
    $out = Join-Path $target $relative
    [void][IO.Directory]::CreateDirectory((Split-Path -Path $out -Parent))
    [IO.File]::Copy($files[$relative], $out, $false)
}
Write-Host "Staged $Stack at $target. Review and ground the template before adopting it."
