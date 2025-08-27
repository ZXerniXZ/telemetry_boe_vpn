#!/bin/bash

# Script per configurare certificati SSL con Let's Encrypt
# Autore: Assistant
# Data: $(date)

set -e

# Colori per output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Verifica parametri
if [ $# -eq 0 ]; then
    print_error "Uso: $0 <dominio> [email]"
    print_error "Esempio: $0 telemetry-boe.com admin@example.com"
    exit 1
fi

DOMAIN=$1
EMAIL=${2:-"admin@$DOMAIN"}

print_status "🔐 Configurazione SSL per dominio: $DOMAIN"
print_status "📧 Email: $EMAIL"

# Verifica che certbot sia installato
if ! command -v certbot &> /dev/null; then
    print_status "📦 Installazione certbot..."
    apt-get update
    apt-get install -y certbot
fi

# Crea directory per certificati
mkdir -p deploy/certs

# Verifica che il dominio sia raggiungibile
print_status "🔍 Verifica raggiungibilità dominio..."
if ! nslookup $DOMAIN &> /dev/null; then
    print_warning "Dominio $DOMAIN non risolvibile. Assicurati che il DNS sia configurato correttamente."
fi

# Ottieni certificato con certbot standalone
print_status "🎫 Richiesta certificato SSL..."
certbot certonly \
    --standalone \
    --pre-hook "docker-compose stop reverse-proxy" \
    --post-hook "docker-compose start reverse-proxy" \
    --email $EMAIL \
    --agree-tos \
    --no-eff-email \
    --domains $DOMAIN \
    --cert-path deploy/certs/live/$DOMAIN/cert.pem \
    --key-path deploy/certs/live/$DOMAIN/privkey.pem \
    --fullchain-path deploy/certs/live/$DOMAIN/fullchain.pem

# Verifica che i certificati siano stati creati
if [ -f "/etc/letsencrypt/live/$DOMAIN/fullchain.pem" ]; then
    print_success "✅ Certificati SSL creati con successo!"
    
    # Copia certificati nella directory del progetto
    print_status "📁 Copia certificati..."
    mkdir -p deploy/certs/live/$DOMAIN
    cp /etc/letsencrypt/live/$DOMAIN/fullchain.pem deploy/certs/live/$DOMAIN/
    cp /etc/letsencrypt/live/$DOMAIN/privkey.pem deploy/certs/live/$DOMAIN/
    
    # Imposta permessi corretti
    chmod 644 deploy/certs/live/$DOMAIN/fullchain.pem
    chmod 600 deploy/certs/live/$DOMAIN/privkey.pem
    
    print_success "✅ Certificati copiati in deploy/certs/live/$DOMAIN/"
else
    print_error "❌ Errore nella creazione dei certificati"
    exit 1
fi

# Crea script per rinnovo automatico
print_status "🔄 Configurazione rinnovo automatico..."
cat > deploy/scripts/renew-ssl.sh << EOF
#!/bin/bash
# Script per rinnovo automatico certificati SSL

certbot renew --quiet --pre-hook "docker-compose stop reverse-proxy" --post-hook "docker-compose start reverse-proxy"

# Copia certificati rinnovati
cp /etc/letsencrypt/live/$DOMAIN/fullchain.pem deploy/certs/live/$DOMAIN/
cp /etc/letsencrypt/live/$DOMAIN/privkey.pem deploy/certs/live/$DOMAIN/

# Riavvia reverse proxy
docker-compose restart reverse-proxy
EOF

chmod +x deploy/scripts/renew-ssl.sh

# Aggiungi cron job per rinnovo automatico
CRON_JOB="0 12 * * * $(pwd)/deploy/scripts/renew-ssl.sh >> /var/log/ssl-renewal.log 2>&1"
(crontab -l 2>/dev/null; echo "$CRON_JOB") | crontab -

print_success "✅ Rinnovo automatico configurato (ogni giorno alle 12:00)"

print_success "🎉 Configurazione SSL completata!"
print_status "📋 Prossimi passi:"
print_status "  1. Avvia i servizi: docker-compose up -d"
print_status "  2. Verifica HTTPS: https://$DOMAIN"
print_status "  3. Controlla logs: docker-compose logs reverse-proxy" 