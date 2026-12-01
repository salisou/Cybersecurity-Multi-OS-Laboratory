Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Get-LabRoot {
    (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path
}

function Test-DockerReady {
    if (-not (Get-Command docker -ErrorAction SilentlyContinue)) {
        throw 'Docker CLI non trovato. Installare/avviare Docker Desktop e riaprire PowerShell.'
    }
    & docker info --format '{{.ServerVersion}}' 2>$null | Out-Null
    if ($LASTEXITCODE -ne 0) {
        throw 'Docker Engine non è raggiungibile. Avviare Docker Desktop e verificare WSL2.'
    }
    & docker compose version | Out-Null
    if ($LASTEXITCODE -ne 0) {
        throw 'Docker Compose v2 non disponibile.'
    }
}

function Invoke-LabCompose {
    param([Parameter(Mandatory)][string[]]$Arguments)
    $root = Get-LabRoot
    Push-Location $root
    try {
        & docker compose @Arguments
        if ($LASTEXITCODE -ne 0) {
            throw "docker compose $($Arguments -join ' ') è terminato con codice $LASTEXITCODE."
        }
    }
    finally {
        Pop-Location
    }
}

Export-ModuleMember -Function Get-LabRoot, Test-DockerReady, Invoke-LabCompose
