[CmdletBinding()]
param(
    [switch]$SkipInstall
)

$ErrorActionPreference = "Stop"
$Root = Resolve-Path (Join-Path $PSScriptRoot "..")
Set-Location $Root

if (-not $SkipInstall) {
    & (Join-Path $PSScriptRoot "setup-dev.ps1")
}

if (-not (Test-Path "package.json")) {
    throw "package.json not found. This project does not appear to have an Electron desktop app."
}

Write-Host "Starting Electron desktop development mode..."
npm run desktop:dev
