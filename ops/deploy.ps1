[CmdletBinding()]
param([string]$Sha = 'HEAD')
$ErrorActionPreference = 'Stop'
$resolved = (git rev-parse --verify "$Sha^{commit}").Trim()
if ($LASTEXITCODE -ne 0) { throw 'El SHA no identifica un commit.' }
$remoteSha = (git ls-remote origin refs/heads/main).Split()[0]
if ($resolved -ne $remoteSha) { throw 'Despliega solo el SHA actual verificado de main.' }
$bundle = Join-Path ([System.IO.Path]::GetTempPath()) "amino-$resolved.tar"
git archive --format=tar -o $bundle $resolved backend ops/amino.service ops/amino.env.example ops/amino-backup.sh ops/amino-backup.service ops/amino-backup.timer ops/amino-backup-install.sh
if ($LASTEXITCODE -ne 0) { throw 'No se pudo crear el artefacto.' }
$digest = (Get-FileHash -LiteralPath $bundle -Algorithm SHA256).Hash.ToLowerInvariant()
scp $bundle "amino:/tmp/amino-$resolved.tar"
if ($LASTEXITCODE -ne 0) { throw 'No se pudo transferir el artefacto.' }
$script = @'
set -eu
sha=$1
digest=$2
case "$sha" in *[!0-9a-f]*|'') exit 1 ;; esac
case "$digest" in *[!0-9a-f]*|'') exit 1 ;; esac
test "${#digest}" -eq 64
printf '%s  %s\n' "$digest" "/tmp/amino-$sha.tar" | sha256sum --check --status
b=$(mktemp -d)
case "$b" in /tmp/tmp.*) ;; *) exit 1 ;; esac
trap 'rm -rf -- "$b" "/tmp/amino-$sha.tar"' EXIT HUP INT TERM
old=$(readlink /opt/amino/current || true)
tar -xf "/tmp/amino-$sha.tar" -C "$b"
cd "$b/backend"
go build -trimpath -o "$b/amino" ./cmd/amino
go build -trimpath -o "$b/migrate" ./cmd/migrate
sudo -n install -d -m 0755 "/opt/amino/migrations/$sha"
sudo -n install -m 0644 migrations/*.sql "/opt/amino/migrations/$sha/"
sudo -n install -m 0755 "$b/migrate" /usr/local/libexec/amino-migrate
sudo -n -u amino_migrator env AMINO_MIGRATIONS="/opt/amino/migrations/$sha" /usr/local/libexec/amino-migrate
sudo -n install -d -o root -g amino -m 0750 /etc/amino
if [ ! -e /etc/amino/amino.env ]; then sudo -n install -o root -g amino -m 0640 "$b/ops/amino.env.example" /etc/amino/amino.env; fi
sudo -n sh "$b/ops/amino-backup-install.sh"
sudo -n install -d -m 0755 "/opt/amino/releases/$sha"
sudo -n install -m 0755 "$b/amino" "/opt/amino/releases/$sha/amino"
sudo -n install -m 0644 "$b/ops/amino.service" /etc/systemd/system/amino.service
sudo -n ln -sfn "/opt/amino/releases/$sha" /opt/amino/current
sudo -n systemctl daemon-reload
if ! sudo -n systemctl restart amino; then
  if [ -n "$old" ]; then sudo -n ln -sfn "$old" /opt/amino/current; sudo -n systemctl restart amino; fi
  exit 1
fi
sleep 2
if ! curl --fail --silent http://127.0.0.1:8080/health >/dev/null; then
  if [ -n "$old" ]; then sudo -n ln -sfn "$old" /opt/amino/current; sudo -n systemctl restart amino; fi
  exit 1
fi
sudo -n systemctl is-active --quiet amino
printf '%s\n' "$sha"
'@
$script | ssh amino "sh -s -- $resolved $digest"
if ($LASTEXITCODE -ne 0) { throw 'El despliegue no superó la comprobación de salud.' }
curl.exe --fail --silent https://amino.albertosolar.me/health | Out-Null
if ($LASTEXITCODE -ne 0) { throw 'El servicio no responde por HTTPS.' }
"Desplegado $resolved"
