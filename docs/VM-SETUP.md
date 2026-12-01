# Progettazione delle macchine virtuali

Questa guida prepara le VM ma non scarica né installa sistemi automaticamente.

## Scelta hypervisor
Prima rilevare edizione Windows, virtualizzazione e hypervisor disponibile. Possibili scelte: Hyper-V (se supportato dall'edizione Windows), VirtualBox oppure VMware Workstation. Evitare di installare più hypervisor senza verificare compatibilità con WSL2 e VBS.

Comandi di inventario:

```powershell
Get-CimInstance Win32_OperatingSystem | Select-Object Caption, Version, OSArchitecture
Get-CimInstance Win32_ComputerSystem | Select-Object HypervisorPresent, TotalPhysicalMemory
wsl --status
docker info
Get-Command VBoxManage -ErrorAction SilentlyContinue
Get-Command vmrun -ErrorAction SilentlyContinue
Get-Command Get-VM -ErrorAction SilentlyContinue
```

## Sistemi previsti
- Windows 11: client e hardening; ISO Microsoft ufficiale e licenza valida.
- Windows Server: servizi, utenti e AD DS solo in rete isolata; Evaluation Center Microsoft o licenza valida.
- Parrot Security: workstation Linux per test autorizzati; download dal sito ufficiale Parrot.
- Metasploitable 2: target intenzionalmente vulnerabile; appliance Rapid7 isolata.

## Rete e snapshot
Creare una rete laboratorio dedicata. Metasploitable deve avere solo una scheda collegata alla rete host-only/interna isolata. Verificare assenza di route verso Internet e LAN. Creare snapshot pulito prima delle esercitazioni distruttive e annotare configurazione e stato della rete.
