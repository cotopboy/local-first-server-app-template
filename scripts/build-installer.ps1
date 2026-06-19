[CmdletBinding()]
param(
    [switch]$SkipTests,
    [switch]$SkipInstall
)

$ErrorActionPreference = "Stop"
$Root = Resolve-Path (Join-Path $PSScriptRoot "..")
Set-Location $Root

if (-not $SkipInstall) {
    & (Join-Path $PSScriptRoot "setup-dev.ps1")
}

if (-not $SkipTests) {
    & (Join-Path $PSScriptRoot "run-tests.ps1") -NoInstall
}

if (Test-Path "package.json") {
    Write-Host "Building full installer..."
    npm run dist
} else {
    Write-Host "No package.json found; building backend only."
    & (Join-Path $PSScriptRoot "build-backend.ps1") -SkipInstall
}

Write-Host "Installer build complete. Check the release directory."
