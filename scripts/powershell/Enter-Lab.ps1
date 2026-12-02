[CmdletBinding()]
param(
    [ValidateSet('kali', 'ubuntu', 'debian', 'parrot', 'alpine', 'fedora')]
    [string]$Service = 'kali'
)

$ErrorActionPreference = 'Stop'
Import-Module (Join-Path $PSScriptRoot 'Lab.Common.psm1') -Force

try {
    $null = Test-LabPrerequisites

    # Alpine usa /bin/sh; gli altri Dockerfile del progetto installano bash.
    $shell = if ($Service -eq 'alpine') { '/bin/sh' } else { 'bash' }

    Write-Host "Apertura shell nel servizio $Service. Digitare exit per uscire." -ForegroundColor Cyan
    Invoke-LabCompose -Operation 'exec' -Arguments @($Service, $shell)
}
catch {
    Write-Host "[ERRORE SHELL] $($_.Exception.Message)" -ForegroundColor Red
    throw
}
