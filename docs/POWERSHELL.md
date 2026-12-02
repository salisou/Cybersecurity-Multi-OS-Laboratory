# Gestione PowerShell del CyberLab-MultiOS

Gli script si trovano in `scripts/powershell/` e gestiscono i sei servizi Docker Compose: Kali, Ubuntu, Debian, Parrot, Alpine e Fedora.

## Prima verifica

Dalla root locale `D:\CyberLab-MultiOS` controllare:

```powershell
$PSVersionTable.PSVersion
wsl --status
wsl --list --verbose
docker version
docker compose version
docker info
.\scripts\powershell\Test-Lab.ps1
```

Il test PowerShell controlla la root, il file Compose, i sei Dockerfile, la cartella `shared`, Docker CLI, Engine, Compose v2, la sintassi YAML e i sei servizi attesi. Non avvia container.

## Comandi disponibili

```powershell
# Avvia tutti i servizi e costruisce le immagini mancanti
.\scripts\powershell\Start-Lab.ps1

# Avvia solo Kali
.\scripts\powershell\Start-Lab.ps1 -Service kali

# Mostra tutti i container, inclusi quelli arrestati
.\scripts\powershell\Status-Lab.ps1

# Mostra i log di Debian
.\scripts\powershell\Logs-Lab.ps1 -Service debian -Tail 50

# Apre una shell in Alpine (/bin/sh)
.\scripts\powershell\Enter-Lab.ps1 -Service alpine

# Riavvia solo Ubuntu
.\scripts\powershell\Restart-Lab.ps1 -Service ubuntu

# Arresta tutti i container senza rimuoverli
.\scripts\powershell\Stop-Lab.ps1

# Menu interattivo
.\scripts\powershell\CyberLab.ps1
```

## Regole di sicurezza

- L'avvio usa `docker compose up -d --build --no-recreate`: costruisce le immagini mancanti e non ricrea i container già presenti.
- L'arresto usa `docker compose stop`: conserva container e dati.
- Il riavvio usa `docker compose restart`.
- Lo stato usa `docker compose ps --all`.
- I log usano `docker compose logs`.
- La shell usa `docker compose exec`.
- Il modulo limita le operazioni Compose ammesse e blocca argomenti distruttivi come `down`, `rm`, `prune`, `volume`, `--volumes`, `-v`, `--remove-orphans`, `--force-recreate`, `--renew-anon-volumes` e `--rmi`.
- Nessuno script elimina container, immagini, volumi o file.
- I dati didattici persistenti vanno salvati in `shared`, montata nei container in `/work`.

Per la spiegazione estesa di funzioni, parametri, operatori, gestione errori e procedura di test, usare il pacchetto documentale della Fase 2 consegnato insieme agli script. La presenza dei file nel repository non prova che Docker Desktop, WSL2 o i container siano già funzionanti: eseguire sempre prima `Test-Lab.ps1`.
