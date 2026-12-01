$ErrorActionPreference = 'Stop'
$scriptDir = $PSScriptRoot
$actions = @{
    '1' = @{ Name = 'Verifica prerequisiti'; File = 'Test-Lab.ps1' }
    '2' = @{ Name = 'Avvia/build container'; File = 'Start-Lab.ps1' }
    '3' = @{ Name = 'Arresta container'; File = 'Stop-Lab.ps1' }
    '4' = @{ Name = 'Riavvia container'; File = 'Restart-Lab.ps1' }
    '5' = @{ Name = 'Mostra stato'; File = 'Status-Lab.ps1' }
}
while ($true) {
    Clear-Host
    Write-Host 'CYBERSECURITY MULTI-OS LABORATORY' -ForegroundColor Cyan
    foreach ($key in @('1','2','3','4','5')) { Write-Host "$key. $($actions[$key].Name)" }
    Write-Host '6. Apri shell Kali'
    Write-Host '0. Esci'
    $choice = Read-Host 'Seleziona'
    if ($choice -eq '0') { break }
    if ($actions.ContainsKey($choice)) {
        & (Join-Path $scriptDir $actions[$choice].File)
    }
    elseif ($choice -eq '6') {
        & (Join-Path $scriptDir 'Enter-Lab.ps1') -Service kali
    }
    else { Write-Warning 'Scelta non valida.' }
    if ($choice -ne '0') { Read-Host 'Premi Invio per continuare' | Out-Null }
}
