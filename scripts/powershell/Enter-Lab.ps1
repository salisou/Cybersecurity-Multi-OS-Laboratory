param(
    [ValidateSet('kali','ubuntu','debian','parrot','alpine','fedora')]
    [string]$Service = 'kali'
)
$ErrorActionPreference = 'Stop'
Import-Module (Join-Path $PSScriptRoot 'Lab.Common.psm1') -Force
Test-DockerReady
Invoke-LabCompose -Arguments @('exec',$Service,'bash')
