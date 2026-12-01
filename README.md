# Cybersecurity Multi-OS Laboratory

Laboratorio didattico multi-sistema per esercitazioni di cybersecurity, amministrazione, networking e difesa.

**Autore e docente:** Docente Moussa Salisou  
**Repository:** https://github.com/salisou/Cybersecurity-Multi-OS-Laboratory

> Stato: struttura iniziale del progetto. Le configurazioni sono modelli da verificare sul computer ospitante prima dell'esecuzione.

## Obiettivi

- Creare ambienti Linux isolati con Docker.
- Integrare macchine virtuali complete per sistemi che richiedono un kernel e un desktop propri.
- Separare rete di gestione, rete laboratorio e sistemi intenzionalmente vulnerabili.
- Automatizzare le operazioni ripetitive con PowerShell.
- Fornire esercitazioni progressive Red Team / Blue Team con obiettivi, comandi, verifiche e soluzioni.

## Architettura

| Tecnologia | Sistemi | Utilizzo |
|---|---|---|
| Docker | Kali, Ubuntu, Debian, Parrot Core, Alpine, Fedora | CLI, servizi, strumenti e test di rete |
| VM | Windows 11, Windows Server, Parrot Security, Metasploitable 2 | Sistemi completi, GUI e scenari multi-host |

I container Linux condividono il kernel Linux fornito dall'ambiente Docker/WSL2: non sono macchine virtuali complete. Per Windows e per sistemi con GUI usare un hypervisor.

## Struttura

- `docker-compose.yml`: orchestrazione dei container.
- `images/`: Dockerfile per ciascuna distribuzione.
- `scripts/powershell/`: gestione e diagnostica del laboratorio.
- `virtual-machines/`: schede di progetto e configurazione delle VM.
- `docs/`: architettura, installazione, rete, sicurezza, VM, immagini Docker e troubleshooting.
- `labs/`: esercitazioni pratiche.
- `shared/`: area condivisa locale (i dati di lavoro non sono inclusi nel repository).

## Avvio rapido

Requisiti preliminari: Windows 11, Docker Desktop con backend WSL2, Docker Compose v2 e PowerShell 7 consigliato (Windows PowerShell 5.1 supportato per gli script base).

1. Clonare il repository.
2. Verificare Docker Desktop e WSL2.
3. Aprire PowerShell nella cartella del repository.
4. Eseguire i controlli:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\scripts\powershell\Test-Lab.ps1
```

5. Solo dopo esito positivo, avviare:

```powershell
.\scripts\powershell\Start-Lab.ps1
```

Per l'avvio e gli altri comandi consultare [la guida di installazione](docs/INSTALLAZIONE.md), [gli script PowerShell](docs/POWERSHELL.md), [l'architettura](docs/ARCHITETTURA.md), [la sicurezza di rete](docs/RETE-E-SICUREZZA.md), [la progettazione VM](docs/VM-SETUP.md) e [l'inventario per la Fase 3](docs/FASE-3-INVENTARIO.md).

## Sicurezza: regole non negoziabili

- Eseguire test solo su sistemi propri o per i quali si dispone di autorizzazione esplicita.
- Metasploitable 2 deve essere collegata esclusivamente a una rete host-only / interna isolata, senza accesso a Internet o alla LAN domestica/aziendale.
- Non pubblicare porte di servizi vulnerabili sull'host o sulla rete.
- Non usare `privileged: true`, mount del socket Docker o cartelle host sensibili nei container di laboratorio.
- Non inserire password, token, chiavi private, dump o dati personali nel repository.
- Prima di ogni esercitazione definire target, autorizzazione, rete, impatto e criterio di arresto.

## Roadmap

- [x] Fase 1 — struttura, architettura e configurazione container iniziale.
- [x] Fase 2 — script PowerShell di gestione e diagnostica.
- [x] Fase 3 — progetto VM e requisiti di rete isolata.
- [x] Fase 4 — segmentazione e regole di sicurezza.
- [x] Fase 5 — laboratori didattici iniziali.
- [x] Fase 6 — test, troubleshooting e ripristino.
- [ ] Fase 7 — installazione e validazione sul PC ospitante (richiede verifiche locali).

Le caselle indicano la documentazione e i file predisposti nel repository, non l'installazione effettiva sul PC.

## Documentazione tecnica

- [Versioni e fonti delle immagini Docker](docs/IMMAGINI-DOCKER.md)
- [Troubleshooting](docs/TROUBLESHOOTING.md)
- [Laboratori pratici](labs/README.md)

## Licenze e immagini

Le immagini Docker e i sistemi operativi di terze parti restano soggetti alle rispettive licenze. Scaricare ISO e appliance solo da fonti ufficiali e verificare checksum e condizioni d'uso. Non redistribuire immagini proprietarie o appliance senza averne i diritti.

## Contributi e modifiche

Usare commit descrittivi. Prima di modificare file di configurazione verificare la versione locale e mantenere una copia di backup.
