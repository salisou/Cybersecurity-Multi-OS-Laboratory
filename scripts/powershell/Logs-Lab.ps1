[CmdletBinding()]
param(
    [ValidateSet('kali', 'ubuntu', 'debian', 'parrot', 'alpine', 'fedora')]
    [string]$Service = 'kali',

    [ValidateRange(1, 10000)]
    [int]$Tail = 100,

    [switch]$Follow
)

$ErrorActionPreference = 'Stop'
Import-Module (Join-Path $PSScriptRoot 'Lab.Common.psm1') -Force

try {
    $null = Test-LabPrerequisites

    # --tail limita il numero di righe; --follow continua a mostrare le nuove righe.
    $arguments = @('--tail', [string]$Tail)

    if ($Follow) {
        $arguments += '--follow'
    }

    $arguments += $Service
    Invoke-LabCompose -Operation 'logs' -Arguments $arguments
}
catch {
    Write-Host "[ERRORE LOG] $($_.Exception.Message)" -ForegroundColor Red
    throw
}
