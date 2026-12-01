$ErrorActionPreference = 'Stop'
Import-Module (Join-Path $PSScriptRoot 'Lab.Common.psm1') -Force
Test-DockerReady
Invoke-LabCompose -Arguments @('stop')
Write-Host 'Container arrestati; dati e container conservati.' -ForegroundColor Green
