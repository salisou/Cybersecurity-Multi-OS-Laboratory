param(
    [ValidateSet('kali','ubuntu','debian','parrot','alpine','fedora')]
    [string]$Service = 'kali',
    [int]$Tail = 100
)
$ErrorActionPreference = 'Stop'
Import-Module (Join-Path $PSScriptRoot 'Lab.Common.psm1') -Force
Test-DockerReady
Invoke-LabCompose -Arguments @('logs','--tail',"$Tail",$Service)
