#!/bin/sh
set -eu
[ "$(id -u)" -eq 0 ]
test -r /etc/letsencrypt/live/amino.albertosolar.me/fullchain.pem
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
    location / { return 308 https://amino.albertosolar.me$request_uri; }
}
server {
    listen 443 ssl default_server;
    listen [::]:443 ssl default_server;
    server_name amino.albertosolar.me;
    ssl_certificate /etc/letsencrypt/live/amino.albertosolar.me/fullchain.pem;
    ssl_certificate_key /etc/letsencrypt/live/amino.albertosolar.me/privkey.pem;
    ssl_protocols TLSv1.2 TLSv1.3;
    add_header X-Content-Type-Options nosniff always;
    location = /health {
        proxy_pass http://127.0.0.1:8080;
        proxy_connect_timeout 3s;
        proxy_read_timeout 5s;
        proxy_set_header Host $host;
    }
    location ^~ /auth/ {
        proxy_pass http://127.0.0.1:8080;
        proxy_http_version 1.1;
        proxy_set_header Host $host;
        proxy_set_header X-Forwarded-Proto https;
        proxy_connect_timeout 3s;
        proxy_read_timeout 10s;
    }
    location ^~ /v1/ {
        proxy_pass http://127.0.0.1:8080;
        proxy_http_version 1.1;
        proxy_set_header Host $host;
        proxy_set_header X-Forwarded-Proto https;
        proxy_connect_timeout 3s;
        proxy_read_timeout 10s;
    }
    location = /ws {
        proxy_pass http://127.0.0.1:8080;
        proxy_http_version 1.1;
        proxy_set_header Host $host;
        proxy_set_header X-Forwarded-Proto https;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection "upgrade";
        proxy_read_timeout 1h;
    }
    location / { return 503; }
}
NGINX
cat > /etc/letsencrypt/renewal-hooks/deploy/amino-nginx <<'HOOK'
#!/bin/sh
set -eu
nginx -t
systemctl reload nginx
HOOK
chmod 0755 /etc/letsencrypt/renewal-hooks/deploy/amino-nginx
nginx -t
systemctl reload nginx
systemctl enable --now certbot.timer
