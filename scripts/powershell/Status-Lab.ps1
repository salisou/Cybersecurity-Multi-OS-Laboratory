[CmdletBinding()]
param(
    [ValidateSet('kali', 'ubuntu', 'debian', 'parrot', 'alpine', 'fedora')]
    [string[]]$Service = @()
)

$ErrorActionPreference = 'Stop'
Import-Module (Join-Path $PSScriptRoot 'Lab.Common.psm1') -Force

try {
    $null = Test-LabPrerequisites

    # --all include anche i container non in esecuzione.
    $arguments = @('--all') + $Service
    Invoke-LabCompose -Operation 'ps' -Arguments $arguments
}
catch {
    Write-Host "[ERRORE STATO] $($_.Exception.Message)" -ForegroundColor Red
    throw
}
