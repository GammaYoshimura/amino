#!/bin/sh
set -eu
[ "$(id -u)" -eq 0 ]
if ! id amino >/dev/null 2>&1; then
  useradd --system --user-group --home-dir /var/lib/amino --shell /usr/sbin/nologin amino
fi
install -d -o root -g root -m 0755 /opt/amino /opt/amino/releases
install -d -o amino -g amino -m 0750 /var/lib/amino
install -d -o root -g amino -m 0750 /etc/amino
