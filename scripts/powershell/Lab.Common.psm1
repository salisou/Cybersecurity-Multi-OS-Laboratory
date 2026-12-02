# Modulo condiviso per tutti gli script PowerShell del CyberLab-MultiOS.
# Compatibilità prevista: Windows PowerShell 5.1 e PowerShell 7 su Windows.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Elenco ufficiale dei servizi: deve corrispondere a docker-compose.yml.
function Get-LabServices {
    return @('kali', 'ubuntu', 'debian', 'parrot', 'alpine', 'fedora')
}

# Risolve la cartella principale partendo da scripts\powershell.
function Get-LabRoot {
    $candidate = [System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..\..'))

    if (-not (Test-Path -LiteralPath $candidate -PathType Container)) {
        throw "Cartella del progetto non trovata: $candidate"
    }

    return $candidate
}

# Restituisce gli argomenti comuni per usare sempre il Compose del progetto.
function Get-LabComposeBaseArguments {
    $root = Get-LabRoot
    $composeFile = Join-Path $root 'docker-compose.yml'

    if (-not (Test-Path -LiteralPath $composeFile -PathType Leaf)) {
        throw "File Compose mancante: $composeFile"
    }

    return @('--project-directory', $root, '-f', $composeFile)
}

# Verifica CLI Docker, Docker Engine e Docker Compose v2.
# Non avvia, arresta o modifica container.
function Test-DockerReady {
    $dockerCommand = Get-Command 'docker' -ErrorAction SilentlyContinue

    if ($null -eq $dockerCommand) {
        throw 'Docker CLI non trovato nel PATH. Avviare/installare Docker Desktop e riaprire PowerShell.'
    }

    $clientOutput = & docker version --format '{{.Client.Version}}' 2>&1
    $clientExitCode = $LASTEXITCODE

    if ($clientExitCode -ne 0 -or [string]::IsNullOrWhiteSpace(($clientOutput | Out-String).Trim())) {
        throw 'Docker CLI non risponde correttamente. Verificare l installazione di Docker Desktop.'
    }

    $engineOutput = & docker info --format '{{.ServerVersion}}' 2>&1
    $engineExitCode = $LASTEXITCODE

    if ($engineExitCode -ne 0 -or [string]::IsNullOrWhiteSpace(($engineOutput | Out-String).Trim())) {
        throw 'Docker Engine non raggiungibile. Avviare Docker Desktop e verificare il backend Linux/WSL2.'
    }

    $composeOutput = & docker compose version 2>&1
    $composeExitCode = $LASTEXITCODE

    if ($composeExitCode -ne 0) {
        throw 'Docker Compose v2 non disponibile. Aggiornare Docker Desktop e verificare docker compose version.'
    }

    return [pscustomobject]@{
        DockerClient = ($clientOutput | Out-String).Trim()
        DockerEngine = ($engineOutput | Out-String).Trim()
        DockerCompose = ($composeOutput | Out-String).Trim()
    }
}

# Controlla struttura, prerequisiti Docker, sintassi Compose e sei servizi attesi.
# Questa funzione è di sola verifica: non crea cartelle e non avvia container.
function Test-LabPrerequisites {
    $root = Get-LabRoot
    $requiredFiles = @(
        'docker-compose.yml',
        'images\kali\Dockerfile',
        'images\ubuntu\Dockerfile',
        'images\debian\Dockerfile',
        'images\parrot\Dockerfile',
        'images\alpine\Dockerfile',
        'images\fedora\Dockerfile',
        'scripts\powershell\Lab.Common.psm1'
    )

    foreach ($relativePath in $requiredFiles) {
        $fullPath = Join-Path $root $relativePath

        if (-not (Test-Path -LiteralPath $fullPath -PathType Leaf)) {
            throw "File richiesto mancante: $fullPath"
        }
    }

    $sharedPath = Join-Path $root 'shared'

    if (-not (Test-Path -LiteralPath $sharedPath -PathType Container)) {
        throw "Cartella condivisa mancante: $sharedPath. Crearla solo dopo aver verificato la struttura del progetto."
    }

    $dockerInfo = Test-DockerReady
    $baseArguments = Get-LabComposeBaseArguments

    # --quiet valida la configurazione senza avviare i servizi.
    $null = & docker compose @baseArguments config --quiet 2>&1
    $configExitCode = $LASTEXITCODE

    if ($configExitCode -ne 0) {
        throw 'Configurazione docker-compose.yml non valida. Eseguire docker compose config per leggere il dettaglio.'
    }

    # Recupera i nomi dei servizi definiti nel file Compose.
    $serviceOutput = & docker compose @baseArguments config --services 2>&1
    $servicesExitCode = $LASTEXITCODE

    if ($servicesExitCode -ne 0) {
        throw 'Impossibile leggere l elenco dei servizi Docker Compose.'
    }

    $actualServices = @(
        $serviceOutput |
            ForEach-Object { ([string]$_).Trim() } |
            Where-Object { -not [string]::IsNullOrWhiteSpace($_) }
    )

    $expectedServices = Get-LabServices
    $missingServices = @($expectedServices | Where-Object { $_ -notin $actualServices })
    $unexpectedServices = @($actualServices | Where-Object { $_ -notin $expectedServices })

    if ($missingServices.Count -gt 0 -or $unexpectedServices.Count -gt 0) {
        $details = @()

        if ($missingServices.Count -gt 0) {
            $details += 'Mancanti: ' + ($missingServices -join ', ')
        }

        if ($unexpectedServices.Count -gt 0) {
            $details += 'Non previsti: ' + ($unexpectedServices -join ', ')
        }

        throw ('I servizi Compose non corrispondono ai sei servizi del progetto. ' + ($details -join ' | '))
    }

    return [pscustomobject]@{
        Root = $root
        DockerClient = $dockerInfo.DockerClient
        DockerEngine = $dockerInfo.DockerEngine
        DockerCompose = $dockerInfo.DockerCompose
        Services = $expectedServices
        ComposeConfiguration = 'Valida'
    }
}

# Esegue solo le operazioni Compose ammesse dalla Fase 2.
# La lista consentita esclude down, rm, prune e gestione/eliminazione volumi.
function Invoke-LabCompose {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateSet('up', 'stop', 'restart', 'ps', 'logs', 'exec')]
        [string]$Operation,

        [string[]]$Arguments = @()
    )

    $blockedArguments = @('down', 'rm', 'prune', 'volume', '--volumes', '-v', '--remove-orphans', '--force-recreate', '--renew-anon-volumes', '--rmi')

    foreach ($argument in $Arguments) {
        if ($blockedArguments -contains $argument.ToLowerInvariant()) {
            throw "Argomento bloccato per sicurezza: $argument"
        }
    }

    $baseArguments = Get-LabComposeBaseArguments
    $composeArguments = @($baseArguments) + @($Operation) + @($Arguments)

    Write-Verbose ('Esecuzione: docker compose ' + ($composeArguments -join ' '))

    # 2>&1 mostra anche gli errori del programma Docker nel terminale.
    & docker compose @composeArguments 2>&1
    $exitCode = $LASTEXITCODE

    if ($exitCode -ne 0) {
        throw "docker compose $Operation è terminato con codice $exitCode. Controllare il messaggio Docker visualizzato sopra."
    }
}

Export-ModuleMember -Function Get-LabServices, Get-LabRoot, Test-DockerReady, Test-LabPrerequisites, Invoke-LabCompose
