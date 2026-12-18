#!/bin/sh
# Ejecutar con sudo en Ubuntu. No inicia servicios de red.
set -eu
[ "$(id -u)" -eq 0 ] || exit 1
. /etc/os-release
[ "$ID" = ubuntu ] && [ "$VERSION_ID" = 26.04 ] || exit 1
export DEBIAN_FRONTEND=noninteractive
apt-get -o Acquire::Retries=3 --error-on=any update
apt-get -o DPkg::Lock::Timeout=120 install -y --no-install-recommends golang-go ca-certificates curl rsync git
go version
rsync --version | head -n 1
