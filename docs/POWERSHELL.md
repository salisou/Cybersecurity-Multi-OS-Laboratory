# Guida agli script PowerShell

Tutti gli script vanno eseguiti dalla cartella del repository oppure tramite il percorso completo. Il modulo `Lab.Common.psm1` centralizza la risoluzione della root, il controllo Docker e l'esecuzione di Compose.

| Script | Funzione |
|---|---|
| `Test-Lab.ps1` | Controlla file, Docker Engine e sintassi Compose; non avvia container |
| `Start-Lab.ps1` | Costruisce e avvia i sei servizi |
| `Stop-Lab.ps1` | Arresta i container senza rimuoverli |
| `Restart-Lab.ps1` | Riavvia i container |
| `Status-Lab.ps1` | Mostra container attivi e arrestati |
| `Logs-Lab.ps1 -Service ubuntu -Tail 50` | Visualizza log di un servizio |
| `Enter-Lab.ps1 -Service kali` | Apre una shell nel container |
| `CyberLab.ps1` | Menu interattivo |

## Esempi

```powershell
.\scripts\powershell\Logs-Lab.ps1 -Service debian -Tail 30
.\scripts\powershell\Enter-Lab.ps1 -Service ubuntu
```

## Spiegazione del flusso

1. `Import-Module` carica funzioni comuni.
2. `Test-DockerReady` controlla che CLI, Engine e Compose siano disponibili.
3. `Invoke-LabCompose` si sposta temporaneamente nella root del repository.
4. L'operatore `&` avvia il programma Docker con argomenti separati.
5. `$LASTEXITCODE` rileva il codice restituito dal processo esterno.
6. `finally { Pop-Location }` ripristina sempre la directory precedente.

Gli script non installano Docker, non modificano il firmware e non scaricano ISO di sistemi operativi.
