[CmdletBinding()]
param(
    [ValidateSet("all", "backend", "unit", "e2e")]
    [string]$Suite = "all",
    [switch]$NoInstall
)

$ErrorActionPreference = "Stop"
$Root = Resolve-Path (Join-Path $PSScriptRoot "..")
Set-Location $Root

if (-not $NoInstall) {
    & (Join-Path $PSScriptRoot "setup-dev.ps1")
}

$Python = Join-Path $Root ".venv\Scripts\python.exe"
if (-not (Test-Path $Python)) {
    throw "Virtual environment not found. Run .\scripts\setup-dev.ps1 first."
}

if ($Suite -eq "all" -or $Suite -eq "backend") {
    Write-Host "Running Python syntax check..."
    & $Python -m compileall app

    if (Test-Path "tests") {
        Write-Host "Running backend pytest suite..."
        & $Python -m pytest tests -q
    }
}

if (($Suite -eq "all" -or $Suite -eq "unit") -and (Test-Path "package.json")) {
    Write-Host "Running JavaScript/Electron unit tests..."
    npm run test:unit
}

if (($Suite -eq "all" -or $Suite -eq "e2e") -and (Test-Path "package.json")) {
    Write-Host "Running Playwright E2E tests..."
    npm run test:e2e
}

Write-Host "Tests complete."
