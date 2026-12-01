# Laboratorio 01 — Inventario di rete locale

## Obiettivo
Identificare interfacce, indirizzi e route del proprio container Linux.

## Prerequisiti
Container avviato e shell aperta. Attività limitata al proprio container.

## Comandi
```bash
ip -br address
ip route
hostname
cat /etc/os-release
```

- `ip -br address`: mostra interfacce e indirizzi in formato compatto.
- `ip route`: visualizza la tabella di instradamento.
- `hostname`: mostra il nome host del container.
- `cat /etc/os-release`: identifica distribuzione e versione.

## Verifica
Annotare interfaccia, indirizzo CIDR, gateway e distribuzione. Non confondere l'indirizzo container con quello del PC host.
