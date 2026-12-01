# Architettura del laboratorio

## Ruoli
- Host Windows: amministrazione, PowerShell, Docker Desktop e hypervisor.
- Container Linux: strumenti CLI, servizi di test, scripting e analisi.
- VM client/server: sistemi completi con identità di rete indipendenti.
- VM vulnerabile: target didattico isolato, mai esposto a reti non fidate.

## Container e VM
Un container isola processi e filesystem ma condivide il kernel Linux dell'host. Una VM virtualizza hardware e avvia un sistema operativo completo. Windows 11, Windows Server e appliance vulnerabili sono quindi previste come VM.

## Risorse iniziali indicative
Con 64 GB RAM host, iniziare con una o due VM per volta e non assegnare tutta la memoria disponibile.

| VM | vCPU | RAM | Disco |
|---|---:|---:|---:|
| Windows 11 | 4 | 8 GB | 80 GB dinamico |
| Windows Server | 2–4 | 6–8 GB | 60 GB dinamico |
| Parrot Security | 2–4 | 4–8 GB | 40 GB dinamico |
| Metasploitable 2 | 1 | 1 GB | disco appliance |

Sono valori iniziali, non requisiti ufficiali. Verificare sempre i requisiti del sistema operativo e mantenere memoria libera per host e Docker.
