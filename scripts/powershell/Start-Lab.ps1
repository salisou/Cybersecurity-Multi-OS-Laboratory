$ErrorActionPreference = 'Stop'
Import-Module (Join-Path $PSScriptRoot 'Lab.Common.psm1') -Force
Test-DockerReady
Write-Host 'Build e avvio dei container del laboratorio...' -ForegroundColor Cyan
Invoke-LabCompose -Arguments @('up','-d','--build')
Invoke-LabCompose -Arguments @('ps')
