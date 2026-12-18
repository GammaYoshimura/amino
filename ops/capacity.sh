#!/bin/sh
# Solo inventario de capacidad. No imprime nombres, direcciones ni variables.
set -eu
. /etc/os-release
[ "$ID" = ubuntu ] && [ "$VERSION_ID" = 26.04 ] || exit 1
printf 'Sistema %s %s\n' "$ID" "$VERSION_ID"
printf 'Arquitectura %s, CPU %s\n' "$(dpkg --print-architecture)" "$(nproc)"
awk '/^MemTotal:|^MemAvailable:/ {print $1, int($2/1024), "MiB"}' /proc/meminfo
df -Pm / | awk 'NR==2 {print "Disco libre:", $4, "MiB"}'
