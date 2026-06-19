[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$Email,

    [Parameter(Mandatory = $true)]
    [string]$MachineId,

    [string]$PrivateKeyPath = "keys\license_private.pem",
    [string]$Tier = "standard",
    [string]$OutputPath
)

$ErrorActionPreference = "Stop"
$Root = Resolve-Path (Join-Path $PSScriptRoot "..")
Set-Location $Root

$Python = Join-Path $Root ".venv\Scripts\python.exe"
if (-not (Test-Path $Python)) {
    & (Join-Path $PSScriptRoot "setup-dev.ps1") -SkipNpm
}

if (-not (Test-Path $PrivateKeyPath)) {
    throw "Private key not found: $PrivateKeyPath"
}

$Generator = "scripts\generate_license.py"
if (-not (Test-Path $Generator)) {
    throw "License generator not found: $Generator"
}

$Args = @(
    $Generator,
    "issue",
    "--private-key", $PrivateKeyPath,
    "--email", $Email,
    "--machine-id", $MachineId,
    "--tier", $Tier
)

Write-Host "Generating activation code for $Email..."
$Code = & $Python @Args

if ($OutputPath) {
    $Code | Set-Content -Path $OutputPath -Encoding UTF8
    Write-Host "Activation code written to $OutputPath"
} else {
    $Code
}
