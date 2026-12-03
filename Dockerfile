FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive \
    TERM=xterm-256color \
    LANG=en_US.UTF-8 \
    LC_ALL=en_US.UTF-8

RUN apt-get update && apt-get install -y \
    curl wget git nano vim sudo tmux htop btop neofetch \
    build-essential python3 python3-pip nodejs npm \
    openjdk-8-jdk openjdk-17-jdk openjdk-21-jdk \
    zip unzip screen net-tools iputils-ping dnsutils jq \
    ca-certificates locales \
    && locale-gen en_US.UTF-8 \
    && rm -rf /var/lib/apt/lists/*

RUN curl -fL https://github.com/tsl0922/ttyd/releases/download/1.7.7/ttyd.x86_64 \
    -o /usr/local/bin/ttyd && chmod +x /usr/local/bin/ttyd

COPY tmux.conf /root/.tmux.conf
COPY start.sh /start.sh
RUN chmod +x /start.sh

WORKDIR /root
EXPOSE 10000
CMD ["/start.sh"]
