[CmdletBinding()]
param(
    [string]$DatabasePath = "app.db",
    [string]$BackupDir = "backups"
)

$ErrorActionPreference = "Stop"
$Root = Resolve-Path (Join-Path $PSScriptRoot "..")
Set-Location $Root

if (-not (Test-Path $DatabasePath)) {
    throw "Database not found: $DatabasePath"
}

New-Item -ItemType Directory -Force -Path $BackupDir | Out-Null

$Stamp = Get-Date -Format "yyyyMMdd-HHmmss"
$Name = [System.IO.Path]::GetFileNameWithoutExtension($DatabasePath)
$Ext = [System.IO.Path]::GetExtension($DatabasePath)
$Target = Join-Path $BackupDir "$Name-$Stamp$Ext"

Copy-Item -LiteralPath $DatabasePath -Destination $Target
Write-Host "Database backup created: $Target"
