#!/bin/bash

echo "🔧 Inicializando Slurm container: $(hostname)"

# Asegurar runtime dirs
mkdir -p /run/slurm
chown -R slurm:slurm /run/slurm

#!/bin/bash

export SLURM_CONF=/etc/slurm/slurm.conf

echo "🔧 Inicializando Slurm container: $HOSTNAME"

# Crear directorios necesarios
mkdir -p /var/spool/slurmctld
mkdir -p /var/spool/slurmd
mkdir -p /run

# Permisos correctos
chown -R root:root /var/spool/slurmctld
chown -R root:root /var/spool/slurmd

# Evitar problemas típicos en Docker
chmod 755 /var/spool/slurmctld
chmod 755 /var/spool/slurmd

# Detectar rol
if [ "$HOSTNAME" = "controller" ]; then
    echo "🚀 Iniciando slurmctld..."
    exec slurmctld -Dvvv
else
    echo "🚀 Iniciando slurmd..."
    exec slurmd -Dvvv
fi