FROM kalilinux/kali-rolling:latest
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y --no-install-recommends \
    bash ca-certificates curl wget iproute2 iputils-ping dnsutils \
    netcat-openbsd tcpdump nmap python3 python3-pip git vim-tiny procps \
    && apt-get clean && rm -rf /var/lib/apt/lists/*
WORKDIR /work
CMD ["sleep", "infinity"]
