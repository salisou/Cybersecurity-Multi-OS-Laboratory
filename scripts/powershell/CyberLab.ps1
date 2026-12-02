[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
$scriptDirectory = $PSScriptRoot
$availableServices = @('kali', 'ubuntu', 'debian', 'parrot', 'alpine', 'fedora')

# Esegue uno degli script presenti nella stessa cartella del menu.
function Invoke-LabMenuScript {
    param(
        [Parameter(Mandatory = $true)]
        [string]$File,

        [string[]]$Arguments = @()
    )

    $scriptPath = Join-Path $scriptDirectory $File

    if (-not (Test-Path -LiteralPath $scriptPath -PathType Leaf)) {
        throw "Script del menu non trovato: $scriptPath"
    }

    & $scriptPath @Arguments
}

# Chiede un servizio e accetta solo i sei nomi previsti.
function Read-LabService {
    Write-Host ('Servizi disponibili: ' + ($availableServices -join ', '))

    do {
        $selection = (Read-Host 'Nome servizio').Trim().ToLowerInvariant()

        if ($availableServices -notcontains $selection) {
            Write-Warning 'Servizio non valido. Riprovare.'
        }
    } while ($availableServices -notcontains $selection)

    return $selection
}

while ($true) {
    Clear-Host
    Write-Host '============================================' -ForegroundColor Cyan
    Write-Host '       CYBERSECURITY MULTI-OS LABORATORY' -ForegroundColor Cyan
    Write-Host '============================================' -ForegroundColor Cyan
    Write-Host '1. Controlla prerequisiti e configurazione'
    Write-Host '2. Avvia i sei container'
    Write-Host '3. Arresta i sei container (senza rimuoverli)'
    Write-Host '4. Riavvia i sei container'
    Write-Host '5. Mostra lo stato'
    Write-Host '6. Visualizza i log di un servizio'
    Write-Host '7. Apri una shell in un servizio'
    Write-Host '0. Esci'

    $choice = Read-Host 'Seleziona un opzione'

    if ($choice -eq '0') {
        break
    }

    try {
        switch ($choice) {
            '1' {
                Invoke-LabMenuScript -File 'Test-Lab.ps1'
            }
            '2' {
                Invoke-LabMenuScript -File 'Start-Lab.ps1'
            }
            '3' {
                Invoke-LabMenuScript -File 'Stop-Lab.ps1'
            }
            '4' {
                Invoke-LabMenuScript -File 'Restart-Lab.ps1'
            }
            '5' {
                Invoke-LabMenuScript -File 'Status-Lab.ps1'
            }
            '6' {
                $service = Read-LabService
                Invoke-LabMenuScript -File 'Logs-Lab.ps1' -Arguments @('-Service', $service, '-Tail', '100')
            }
            '7' {
                $service = Read-LabService
                Invoke-LabMenuScript -File 'Enter-Lab.ps1' -Arguments @('-Service', $service)
            }
            default {
                Write-Warning 'Scelta non valida. Selezionare un numero da 0 a 7.'
            }
        }
    }
    catch {
        Write-Host "[ERRORE] $($_.Exception.Message)" -ForegroundColor Red
    }

    if ($choice -ne '0') {
        [void](Read-Host 'Premi Invio per tornare al menu')
    }
}

Write-Host 'Menu CyberLab chiuso.' -ForegroundColor Cyan
