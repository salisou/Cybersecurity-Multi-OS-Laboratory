# Immagini Docker e aggiornamento versioni

Le immagini base sono riferimenti di distribuzione, non VM complete. Prima di ogni build verificare tag e architettura nel registry ufficiale.

| Sistema | Immagine | Tag nel progetto | Fonte |
|---|---|---|---|
| Kali | kalilinux/kali-rolling | latest | https://hub.docker.com/r/kalilinux/kali-rolling |
| Ubuntu | ubuntu | 26.04 | https://hub.docker.com/_/ubuntu |
| Debian | debian | 13-slim | https://hub.docker.com/_/debian |
| Parrot | parrotsec/core | latest | https://hub.docker.com/r/parrotsec/core |
| Alpine | alpine | 3.24 | https://hub.docker.com/_/alpine |
| Fedora | fedora | 45 | https://hub.docker.com/_/fedora |

Le versioni sono state confrontate con le pagine Docker Hub consultate il 1 dicembre 2026. I tag mobili come `latest` e `kali-rolling` possono cambiare nel tempo. Per build riproducibili, in un passaggio successivo fissare digest verificati e aggiornare consapevolmente.

Se un tag non è disponibile per l'architettura del PC, non sostituirlo con immagini casuali: controllare i tag ufficiali e l'architettura supportata.
