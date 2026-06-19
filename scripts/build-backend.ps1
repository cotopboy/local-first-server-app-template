[CmdletBinding()]
param(
    [string]$SpecPath = "packaging\backend.spec",
    [switch]$SkipInstall
)

$ErrorActionPreference = "Stop"
$Root = Resolve-Path (Join-Path $PSScriptRoot "..")
Set-Location $Root

if (-not $SkipInstall) {
    & (Join-Path $PSScriptRoot "setup-dev.ps1") -SkipNpm
}

$Python = Join-Path $Root ".venv\Scripts\python.exe"
if (-not (Test-Path $Python)) {
    throw "Virtual environment not found. Run .\scripts\setup-dev.ps1 first."
}

if (-not (Test-Path $SpecPath)) {
    throw "PyInstaller spec not found: $SpecPath"
}

Write-Host "Installing PyInstaller if needed..."
& $Python -m pip install pyinstaller

Write-Host "Building backend executable from $SpecPath..."
& $Python -m PyInstaller $SpecPath --noconfirm

Write-Host "Backend build complete."
