#!/bin/sh
set -eu
[ "$(id -u)" -eq 0 ]
export DEBIAN_FRONTEND=noninteractive
apt-get -o DPkg::Lock::Timeout=120 install -y --no-install-recommends nginx certbot
install -d -o root -g root -m 0755 /var/www/amino-acme
cat > /etc/nginx/sites-available/amino-acme <<'NGINX'
server {
    listen 80 default_server;
    listen [::]:80 default_server;
    server_name amino.albertosolar.me;
    location ^~ /.well-known/acme-challenge/ {
        root /var/www/amino-acme;
        default_type text/plain;
        try_files $uri =404;
    }
    location / { return 404; }
}
NGINX
if [ -L /etc/nginx/sites-enabled/default ]; then
    rm /etc/nginx/sites-enabled/default
fi
ln -sfn /etc/nginx/sites-available/amino-acme /etc/nginx/sites-enabled/amino-acme
nginx -t
systemctl enable --now nginx
systemctl reload nginx
