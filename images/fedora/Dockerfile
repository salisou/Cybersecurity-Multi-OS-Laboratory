FROM fedora:42
RUN dnf -y install bash ca-certificates curl wget iproute iputils bind-utils \
    nmap-ncat tcpdump python3 python3-pip git vim-minimal procps-ng \
    && dnf clean all
WORKDIR /work
CMD ["sleep", "infinity"]
