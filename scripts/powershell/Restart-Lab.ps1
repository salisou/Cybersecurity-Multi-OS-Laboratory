[CmdletBinding()]
param(
    [ValidateSet('kali', 'ubuntu', 'debian', 'parrot', 'alpine', 'fedora')]
    [string[]]$Service = @('kali', 'ubuntu', 'debian', 'parrot', 'alpine', 'fedora')
)

$ErrorActionPreference = 'Stop'
Import-Module (Join-Path $PSScriptRoot 'Lab.Common.psm1') -Force

try {
    $null = Test-LabPrerequisites

    Write-Host ('Riavvio dei servizi: ' + ($Service -join ', ')) -ForegroundColor Cyan

    # restart riavvia i container esistenti senza ricostruire o rimuovere immagini e volumi.
    Invoke-LabCompose -Operation 'restart' -Arguments $Service

    Invoke-LabCompose -Operation 'ps' -Arguments @('--all')
}
catch {
    Write-Host "[ERRORE RIAVVIO] $($_.Exception.Message)" -ForegroundColor Red
    throw
}
