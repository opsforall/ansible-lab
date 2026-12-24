FROM ubuntu:24.04

ENV container=docker

RUN apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
         systemd systemd-sysv dbus openssh-server sudo cron \
         python3 python3-apt vim curl ca-certificates iproute2 iputils-ping \
    && rm -rf /var/lib/apt/lists/*

# L'image Ubuntu empêche apt de démarrer les services : on retire ce blocage
RUN rm -f /usr/sbin/policy-rc.d \
    && systemctl disable ssh.socket \
    && systemctl enable ssh.service cron.service \
    && systemctl mask getty.target console-getty.service systemd-udevd.service

# Accès de lab : root / ansible, joignable seulement depuis le codespace
RUN echo 'root:ansible' | chpasswd \
    && printf 'PermitRootLogin yes\nPasswordAuthentication yes\n' > /etc/ssh/sshd_config.d/00-lab.conf

STOPSIGNAL SIGRTMIN+3
CMD ["/sbin/init"]
