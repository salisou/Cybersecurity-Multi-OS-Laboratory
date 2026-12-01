# Troubleshooting

## Docker CLI non trovato
Verificare Docker Desktop, chiudere e riaprire PowerShell, quindi eseguire `docker version`.

## Docker Engine non raggiungibile
Avviare Docker Desktop e controllare il backend WSL2. Eseguire `wsl --status` e `docker info`.

## Build fallita
Eseguire `docker compose build --no-cache` per vedere i dettagli. Verificare disponibilità dei tag base e connessione Internet. Non cambiare tag alla cieca: controllare prima le immagini ufficiali.

## Container non raggiunge un altro servizio
Verificare che entrambi siano sulla stessa rete Compose e che il servizio destinazione sia attivo. Usare il nome servizio DNS Compose, non un IP statico memorizzato.

## Spazio insufficiente
Controllare spazio host e uso Docker con `docker system df`. Non eseguire `docker system prune --all --volumes` senza valutare i dati: può cancellare risorse utili.

## VM lenta o hypervisor incompatibile
Controllare virtualizzazione UEFI, memoria assegnata, spazio disco e compatibilità tra hypervisor, WSL2 e funzionalità di sicurezza Windows. Non disabilitare VBS/Memory Integrity come prima soluzione.
