[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
Import-Module (Join-Path $PSScriptRoot 'Lab.Common.psm1') -Force

Write-Host '=== CYBERLAB MULTI-OS: CONTROLLI PRELIMINARI ===' -ForegroundColor Cyan

try {
    $result = Test-LabPrerequisites

    Write-Host "[OK] Cartella progetto: $($result.Root)" -ForegroundColor Green
    Write-Host "[OK] Docker Client: $($result.DockerClient)" -ForegroundColor Green
    Write-Host "[OK] Docker Engine: $($result.DockerEngine)" -ForegroundColor Green
    Write-Host "[OK] Docker Compose: $($result.DockerCompose)" -ForegroundColor Green
    Write-Host "[OK] Configurazione Compose: $($result.ComposeConfiguration)" -ForegroundColor Green
    Write-Host ('[OK] Servizi: ' + ($result.Services -join ', ')) -ForegroundColor Green
    Write-Host ''
    Write-Host 'Controlli completati. Nessun container è stato avviato o arrestato.' -ForegroundColor Green
}
catch {
    Write-Host "[ERRORE] $($_.Exception.Message)" -ForegroundColor Red
    throw
}
