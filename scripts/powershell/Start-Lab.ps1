[CmdletBinding()]
param(
    [ValidateSet('kali', 'ubuntu', 'debian', 'parrot', 'alpine', 'fedora')]
    [string[]]$Service = @('kali', 'ubuntu', 'debian', 'parrot', 'alpine', 'fedora')
)

$ErrorActionPreference = 'Stop'
Import-Module (Join-Path $PSScriptRoot 'Lab.Common.psm1') -Force

try {
    # Non procedere se file, Docker Engine o configurazione Compose non sono validi.
    $null = Test-LabPrerequisites

    Write-Host ('Avvio dei servizi: ' + ($Service -join ', ')) -ForegroundColor Cyan
    Write-Host 'Le immagini vengono costruite se necessario; i container esistenti non vengono ricreati.' -ForegroundColor Yellow

    # -d esegue in background; --build costruisce le immagini; --no-recreate evita di sostituire container esistenti.
    Invoke-LabCompose -Operation 'up' -Arguments (@('-d', '--build', '--no-recreate') + $Service)

    # Mostra lo stato di tutti i container del progetto, inclusi quelli arrestati.
    Invoke-LabCompose -Operation 'ps' -Arguments @('--all')
}
catch {
    Write-Host "[ERRORE AVVIO] $($_.Exception.Message)" -ForegroundColor Red
    throw
}
