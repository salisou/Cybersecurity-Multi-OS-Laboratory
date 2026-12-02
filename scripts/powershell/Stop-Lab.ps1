[CmdletBinding()]
param(
    [ValidateSet('kali', 'ubuntu', 'debian', 'parrot', 'alpine', 'fedora')]
    [string[]]$Service = @('kali', 'ubuntu', 'debian', 'parrot', 'alpine', 'fedora')
)

$ErrorActionPreference = 'Stop'
Import-Module (Join-Path $PSScriptRoot 'Lab.Common.psm1') -Force

try {
    $null = Test-LabPrerequisites

    Write-Host ('Arresto dei servizi: ' + ($Service -join ', ')) -ForegroundColor Cyan

    # stop arresta i container ma non li rimuove e non elimina i volumi.
    Invoke-LabCompose -Operation 'stop' -Arguments $Service

    Write-Host 'Container arrestati e conservati. Nessun volume o dato è stato eliminato.' -ForegroundColor Green
    Invoke-LabCompose -Operation 'ps' -Arguments @('--all')
}
catch {
    Write-Host "[ERRORE ARRESTO] $($_.Exception.Message)" -ForegroundColor Red
    throw
}
