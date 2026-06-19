[CmdletBinding()]
param(
    [string]$HostName = "0.0.0.0",
    [int]$Port = 8000,
    [switch]$Reload,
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

$env:APP_DEBUG = "1"
$Args = @("app.main:app", "--host", $HostName, "--port", "$Port")
if ($Reload) {
    $Args += "--reload"
}

Write-Host "Starting FastAPI at http://$HostName`:$Port"
& $Python -m uvicorn @Args
