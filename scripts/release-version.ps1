[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$Version,
    [switch]$SkipTests
)

$ErrorActionPreference = "Stop"
$Root = Resolve-Path (Join-Path $PSScriptRoot "..")
Set-Location $Root

if ($Version -notmatch "^\d+\.\d+\.\d+(-[0-9A-Za-z.-]+)?$") {
    throw "Version must look like 1.2.3 or 1.2.3-beta.1"
}

if (Test-Path "package.json") {
    Write-Host "Updating package.json version to $Version..."
    npm version $Version --no-git-tag-version
}

if (Test-Path "pyproject.toml") {
    Write-Warning "pyproject.toml exists. Update its version manually or extend this script."
}

if (-not $SkipTests) {
    & (Join-Path $PSScriptRoot "run-tests.ps1") -NoInstall
}

& (Join-Path $PSScriptRoot "build-installer.ps1") -SkipTests -SkipInstall

Write-Host "Release artifacts built for version $Version."
Write-Host "Review CHANGELOG.md, commit changes, tag the release, and upload files from release/."
