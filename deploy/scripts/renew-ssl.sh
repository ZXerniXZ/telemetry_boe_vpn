#!/bin/bash
# Script per rinnovo automatico certificati SSL

certbot renew --quiet --pre-hook "docker-compose stop reverse-proxy" --post-hook "docker-compose start reverse-proxy"

# Copia certificati rinnovati
cp /etc/letsencrypt/live/vrbuoycs.sophyai.io/fullchain.pem deploy/certs/live/vrbuoycs.sophyai.io/
cp /etc/letsencrypt/live/vrbuoycs.sophyai.io/privkey.pem deploy/certs/live/vrbuoycs.sophyai.io/

# Riavvia reverse proxy
docker-compose restart reverse-proxy
