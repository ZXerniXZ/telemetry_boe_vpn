#!/bin/bash

# Script per configurazione SSL con Let's Encrypt
# Autore: DevOps/SRE
# Data: $(date)

set -e

# Colori per output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Funzione per stampare messaggi colorati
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

# Configurazione
DOMAIN="vrbuoycs.sophyai.io"
EMAIL="admin@sophyai.io"
CERT_DIR="/etc/letsencrypt/live/$DOMAIN"
DEPLOY_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

print_status "🔐 Configurazione SSL per $DOMAIN"

# Verifica che il dominio punti al server
print_status "🔍 Verifica DNS per $DOMAIN..."
if ! nslookup $DOMAIN > /dev/null 2>&1; then
    print_error "Impossibile risolvere $DOMAIN. Verifica la configurazione DNS."
    exit 1
fi

# Installa certbot se non presente
if ! command -v certbot &> /dev/null; then
    print_status "📦 Installazione certbot..."
    apt-get update
    apt-get install -y certbot
fi

# Crea directory per i certificati
mkdir -p "$DEPLOY_DIR/certs"

# Verifica se i certificati esistono già
if [ -d "$CERT_DIR" ]; then
    print_warning "Certificati esistenti trovati. Verifica validità..."
    if certbot certificates | grep -q "$DOMAIN"; then
        print_status "🔄 Rinnovo certificati esistenti..."
        certbot renew --quiet
    fi
else
    print_status "🆕 Generazione nuovi certificati..."
    
    # Ferma temporaneamente Nginx se in esecuzione
    if docker ps | grep -q telemetry_nginx; then
        print_status "⏸️ Fermando Nginx temporaneamente..."
        docker stop telemetry_nginx || true
    fi
    
    # Genera certificati con standalone
    certbot certonly \
        --standalone \
        --email $EMAIL \
        --agree-tos \
        --no-eff-email \
        --domains $DOMAIN \
        --non-interactive
    
    print_success "✅ Certificati generati con successo!"
fi

# Copia certificati nella directory del progetto
print_status "📁 Copia certificati nella directory del progetto..."
cp -r "$CERT_DIR" "$DEPLOY_DIR/certs/"

# Imposta permessi corretti
chmod 600 "$DEPLOY_DIR/certs/$DOMAIN/privkey.pem"
chmod 644 "$DEPLOY_DIR/certs/$DOMAIN/fullchain.pem"

print_success "🎉 Configurazione SSL completata!"
print_status "📋 Prossimi passi:"
print_status "   1. Avvia i servizi: docker-compose up -d"
print_status "   2. Verifica HTTPS: https://$DOMAIN"
print_status "   3. Configura rinnovo automatico: crontab -e"
print_status "      Aggiungi: 0 12 * * * /usr/bin/certbot renew --quiet && docker-compose restart reverse-proxy" 