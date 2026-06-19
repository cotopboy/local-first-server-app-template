[CmdletBinding()]
param(
    [string]$ProductName = "Local Manager",
    [string]$DataDir
)

$ErrorActionPreference = "Stop"

if (-not $DataDir) {
    $AppData = [Environment]::GetFolderPath("ApplicationData")
    $DataDir = Join-Path $AppData $ProductName
}

New-Item -ItemType Directory -Force -Path $DataDir | Out-Null
Write-Host "Opening app data directory: $DataDir"
explorer.exe $DataDir
