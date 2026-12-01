$ErrorActionPreference = 'Stop'
Import-Module (Join-Path $PSScriptRoot 'Lab.Common.psm1') -Force
Write-Host '=== CyberLab: verifica prerequisiti ===' -ForegroundColor Cyan
$root = Get-LabRoot
Write-Host "Cartella progetto: $root"
foreach ($path in @('docker-compose.yml','images\kali\Dockerfile','images\ubuntu\Dockerfile','images\debian\Dockerfile','images\parrot\Dockerfile','images\alpine\Dockerfile','images\fedora\Dockerfile')) {
    if (Test-Path (Join-Path $root $path)) { Write-Host "[OK] $path" -ForegroundColor Green }
    else { Write-Host "[MANCANTE] $path" -ForegroundColor Red; throw "File mancante: $path" }
}
Test-DockerReady
Push-Location $root
try {
    & docker compose config --quiet
    if ($LASTEXITCODE -ne 0) { throw 'Configurazione Compose non valida.' }
    Write-Host '[OK] Docker Compose: sintassi valida' -ForegroundColor Green
}
finally { Pop-Location }
Write-Host 'Verifica completata. Nessun container è stato avviato.' -ForegroundColor Green
