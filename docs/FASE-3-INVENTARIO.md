# Fase 3 — Inventario e preparazione delle VM

Prima di creare VM, raccogliere lo stato reale del computer. Non assumere che Hyper-V, VirtualBox o VMware siano installati.

## Esecuzione

Da PowerShell nella cartella del repository:

```powershell
.\scripts\powershell\Get-LabHostInfo.ps1
```

Condividere l'output, oscurando eventuali dati che non si desidera comunicare. Lo script non stampa seriali, Product Key o identificativi personali e non modifica il sistema.

## Decisione hypervisor

La scelta dipende da edizione Windows, virtualizzazione firmware, funzionalità già abilitate e compatibilità WSL2/Docker. Non installare un secondo hypervisor prima di aver valutato quello già presente.

## Sequenza VM

1. Creare rete interna/host-only.
2. Creare Parrot Security e verificare la connettività nel segmento.
3. Creare Windows 11 e Windows Server con ISO ufficiali e licenze appropriate.
4. Importare Metasploitable 2 per ultima, collegandola esclusivamente alla rete isolata.
5. Verificare che Metasploitable non raggiunga gateway, LAN o Internet.
6. Creare snapshot iniziale e documentare indirizzi e impostazioni.

## Condizione di sicurezza

Non accendere Metasploitable 2 se la scheda è impostata su Bridge/Bridged o su una rete con accesso alla LAN. La rete Docker Compose predefinita non è il segmento isolato per Metasploitable.
