FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

# ========================
# INSTALAR SLURM + DOCKER CLIENT
# ========================
RUN apt update && apt install -y \
    slurm-wlm \
    openssh-server \
    sudo \
    vim \
    iputils-ping \
    net-tools \
    docker.io \
    && rm -rf /var/lib/apt/lists/*

# ========================
# USUARIO SLURM
# ========================
RUN id -u slurm || useradd -r -m -s /bin/bash slurm

# ========================
# DIRECTORIOS
# ========================
RUN mkdir -p \
    /var/spool/slurmctld \
    /var/spool/slurmd \
    /var/log/slurm \
    /run/slurm \
    /var/run/sshd

# ========================
# PERMISOS
# ========================
RUN chown -R root:root \
    /var/spool/slurmctld \
    /var/spool/slurmd \
    /var/log/slurm \
    /run/slurm

RUN chmod 700 /var/spool/slurmctld /var/spool/slurmd
RUN chmod 755 /var/log/slurm /run/slurm

# ========================
# ENTRYPOINT
# ========================
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]