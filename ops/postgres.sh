#!/bin/sh
set -eu
[ "$(id -u)" -eq 0 ]
export DEBIAN_FRONTEND=noninteractive
apt-get -o DPkg::Lock::Timeout=120 install -y --no-install-recommends postgresql postgresql-client
id amino >/dev/null
if ! id amino_migrator >/dev/null 2>&1; then
  useradd --system --user-group --no-create-home --shell /usr/sbin/nologin amino_migrator
fi
systemctl enable --now postgresql
runuser -u postgres -- psql -v ON_ERROR_STOP=1 -d postgres <<'SQL'
SELECT 'CREATE ROLE amino LOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOINHERIT' WHERE NOT EXISTS (SELECT FROM pg_roles WHERE rolname='amino') \gexec
SELECT 'CREATE ROLE amino_migrator LOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOINHERIT' WHERE NOT EXISTS (SELECT FROM pg_roles WHERE rolname='amino_migrator') \gexec
SELECT 'CREATE DATABASE amino OWNER amino_migrator' WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname='amino') \gexec
REVOKE ALL ON DATABASE amino FROM PUBLIC;
GRANT CONNECT ON DATABASE amino TO amino;
SQL
runuser -u postgres -- psql -v ON_ERROR_STOP=1 -d amino <<'SQL'
REVOKE ALL ON SCHEMA public FROM PUBLIC;
ALTER SCHEMA public OWNER TO amino_migrator;
GRANT USAGE ON SCHEMA public TO amino;
SQL
runuser -u amino -- psql -X -v ON_ERROR_STOP=1 -d amino -c 'SELECT current_user'
