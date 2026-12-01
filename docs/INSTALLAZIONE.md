# Installazione e primo avvio

## 1. Requisiti

- Windows 11 aggiornato.
- Virtualizzazione hardware abilitata nel firmware UEFI.
- Docker Desktop aggiornato con backend WSL2.
- WSL2 e una distribuzione Linux funzionante.
- PowerShell 5.1 o 7.
- Connessione Internet per scaricare le immagini.
- Spazio libero adeguato: le immagini e le VM possono occupare decine o centinaia di GB.

Non installare o attivare funzionalità Windows senza aver verificato edizione, policy aziendali e stato attuale del PC.

## 2. Clonare

```powershell
git clone https://github.com/salisou/Cybersecurity-Multi-OS-Laboratory.git
Set-Location .\Cybersecurity-Multi-OS-Laboratory
```

## 3. Verificare

```powershell
docker version
docker compose version
wsl --status
.\scripts\powershell\Test-Lab.ps1
```

Se PowerShell blocca lo script, usare solo per la sessione corrente:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
```

## 4. Avviare e verificare

```powershell
.\scripts\powershell\Start-Lab.ps1
.\scripts\powershell\Status-Lab.ps1
.\scripts\powershell\Enter-Lab.ps1 -Service kali
```

Uscire dalla shell container con `exit`.

## 5. Arrestare

```powershell
.\scripts\powershell\Stop-Lab.ps1
```

Stop non elimina i container. Per eliminare i container del progetto (non i volumi nominati, che qui non sono definiti):

```powershell
docker compose down
```

Non eseguire `down -v` senza aver prima valutato i dati da eliminare.
