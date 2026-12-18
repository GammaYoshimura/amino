#!/bin/sh
set -eu
umask 077

directory=/var/backups/amino
recipient_file=/etc/amino-backup/recipient
recipient=$(cat "$recipient_file")
case "$recipient" in age1*) ;; *) exit 1 ;; esac

stamp=$(date -u +%Y%m%dT%H%M%SZ)
working=$(mktemp -d "$directory/.amino-$stamp.XXXXXX")
plain="$working/database.dump"
temporary="$working/database.dump.age"
cleanup() {
    rm -f -- "$plain" "$temporary"
    rmdir "$working" 2>/dev/null || true
}
trap cleanup EXIT HUP INT TERM

PGHOST=/var/run/postgresql PGDATABASE=amino PGUSER=amino_migrator \
  pg_dump --format=custom --no-owner --no-acl --file="$plain"
age --encrypt --recipient "$recipient" --output "$temporary" "$plain"

test -s "$temporary"
chmod 0600 "$temporary"
rm -f -- "$plain"
mv "$temporary" "$directory/amino-$stamp.dump.age"
rmdir "$working"
trap - EXIT HUP INT TERM
find "$directory" -maxdepth 1 -type f -name 'amino-*.dump.age' -mmin +10080 -delete
