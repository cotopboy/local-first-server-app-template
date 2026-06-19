[CmdletBinding(SupportsShouldProcess = $true)]
param(
    [switch]$IncludeNodeModules
)

$ErrorActionPreference = "Stop"
$Root = Resolve-Path (Join-Path $PSScriptRoot "..")
Set-Location $Root

$Targets = @("build", "dist", "release", ".pytest_cache", "htmlcov")
if ($IncludeNodeModules) {
    $Targets += "node_modules"
}

foreach ($Target in $Targets) {
    $Resolved = Join-Path $Root $Target
    if (Test-Path $Resolved) {
        if ($PSCmdlet.ShouldProcess($Resolved, "Remove build output")) {
            Remove-Item -LiteralPath $Resolved -Recurse -Force
            Write-Host "Removed $Resolved"
        }
    }
}

Write-Host "Clean complete. User data, databases, keys, uploads, and logs were not touched."
