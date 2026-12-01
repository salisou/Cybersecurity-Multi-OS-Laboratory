# Rete e sicurezza

## Modello consigliato
1. Rete di gestione: accesso host alle console delle VM; nessun servizio vulnerabile pubblicato.
2. Rete laboratorio interna: comunicazione tra Kali/Parrot e target autorizzati.
3. Rete vulnerabile: segmento host-only o internal network senza accesso a Internet o LAN.

## Metasploitable 2
- Collegare la scheda esclusivamente a una rete host-only o interna dedicata.
- Non usare bridge verso la rete fisica.
- Non configurare port forwarding.
- Evitare condivisione clipboard/cartelle con dati sensibili.
- Spegnere la VM quando non si svolgono esercitazioni.
- Creare uno snapshot pulito prima dei test.

## Docker
La rete Compose `cyberlab-network` è una bridge network con accesso outbound: è destinata ai container di strumenti e aggiornamenti, non ai target vulnerabili. Non collegare Metasploitable a questa rete.

Per una rete Docker senza accesso esterno creare un segmento separato con `internal: true` e collegare solo container progettati per quel segmento. La comunicazione VM-Docker richiede configurazione host specifica e test controllati.

## Regole
Solo sistemi posseduti o autorizzati. Nessuna scansione di reti pubbliche o terze parti. Nessuna credenziale reale nei laboratori. Limitare privilegi e capabilities. Documentare target, IP, autorizzazione e criterio di arresto.
