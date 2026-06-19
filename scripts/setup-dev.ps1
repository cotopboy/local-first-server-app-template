[CmdletBinding()]
param(
    [switch]$SkipPython,
    [switch]$SkipNpm
)

$ErrorActionPreference = "Stop"
$Root = Resolve-Path (Join-Path $PSScriptRoot "..")
Set-Location $Root

Write-Host "Project root: $Root"

if (-not $SkipPython) {
    if (-not (Test-Path ".venv")) {
        Write-Host "Creating Python virtual environment..."
        python -m venv .venv
    }

    $Python = Join-Path $Root ".venv\Scripts\python.exe"
    if (-not (Test-Path $Python)) {
        throw "Could not find venv python at $Python"
    }

    Write-Host "Upgrading pip..."
    & $Python -m pip install --upgrade pip

    if (Test-Path "requirements.txt") {
        Write-Host "Installing production Python dependencies..."
        & $Python -m pip install -r requirements.txt
    }

    if (Test-Path "requirements-test.txt") {
        Write-Host "Installing test Python dependencies..."
        & $Python -m pip install -r requirements-test.txt
    }
}

if (-not $SkipNpm) {
    if (Test-Path "package.json") {
        Write-Host "Installing npm dependencies..."
        npm install
    }
}

Write-Host "Development setup complete."
