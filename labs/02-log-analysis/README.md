# Laboratorio 02 — Analisi dei log

## Obiettivo
Filtrare eventi di esempio e contare le occorrenze senza modificare i log originali.

## Preparazione
```bash
cat > eventi.log <<'EOF'
INFO login riuscito utente1
ERROR autenticazione fallita utente2
WARNING spazio disco
ERROR autenticazione fallita utente2
INFO servizio avviato
EOF
```

## Esercizi
```bash
grep -n 'ERROR' eventi.log
grep -i 'error' eventi.log | wc -l
grep 'ERROR' eventi.log | sort | uniq -c
grep -v 'ERROR' eventi.log
```

- `grep -n`: cerca una stringa e mostra il numero di riga.
- `-i`: ignora maiuscole/minuscole.
- `wc -l`: conta le righe ricevute.
- `sort | uniq -c`: raggruppa righe identiche e ne conta le ripetizioni.
- `grep -v`: mostra le righe che non corrispondono.

## Soluzione attesa
ERROR compare in 2 righe. La pipeline con `sort` e `uniq -c` mostra conteggio 2 per l'evento ripetuto.
