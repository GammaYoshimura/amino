#!/bin/sh
set -eu
[ "$(id -u)" -eq 0 ]
export DEBIAN_FRONTEND=noninteractive
script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)

if ! command -v age >/dev/null 2>&1 || ! command -v age-keygen >/dev/null 2>&1; then
    apt-get -o DPkg::Lock::Timeout=120 install -y --no-install-recommends age
fi

install -d -o root -g amino_migrator -m 0750 /etc/amino-backup
install -d -o amino_migrator -g amino_migrator -m 0700 /var/backups/amino
if [ ! -s /etc/amino-backup/identity.txt ]; then
    age-keygen -o /etc/amino-backup/identity.txt >/dev/null 2>&1
    chown root:amino_migrator /etc/amino-backup/identity.txt
    chmod 0640 /etc/amino-backup/identity.txt
fi
if [ ! -s /etc/amino-backup/recipient ]; then
    age-keygen -y /etc/amino-backup/identity.txt > /etc/amino-backup/recipient
fi
chown root:amino_migrator /etc/amino-backup/identity.txt /etc/amino-backup/recipient
chmod 0640 /etc/amino-backup/identity.txt /etc/amino-backup/recipient

install -o root -g root -m 0755 "$script_dir/amino-backup.sh" /usr/local/sbin/amino-backup
install -o root -g root -m 0644 "$script_dir/amino-backup.service" /etc/systemd/system/amino-backup.service
install -o root -g root -m 0644 "$script_dir/amino-backup.timer" /etc/systemd/system/amino-backup.timer
systemctl daemon-reload
systemctl enable --now amino-backup.timer
systemctl start amino-backup.service
