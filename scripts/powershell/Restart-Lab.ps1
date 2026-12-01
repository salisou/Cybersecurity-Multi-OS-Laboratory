$ErrorActionPreference = 'Stop'
Import-Module (Join-Path $PSScriptRoot 'Lab.Common.psm1') -Force
Test-DockerReady
Invoke-LabCompose -Arguments @('restart')
Invoke-LabCompose -Arguments @('ps')
