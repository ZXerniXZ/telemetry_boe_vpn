#!/bin/bash

# Script di deploy completo per Telemetry BOE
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
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

print_status "🚀 Deploy completo Telemetry BOE"

# Verifica prerequisiti
print_status "🔍 Verifica prerequisiti..."

if ! command -v docker &> /dev/null; then
    print_error "Docker non è installato"
    exit 1
fi

if ! command -v docker-compose &> /dev/null && ! docker compose version &> /dev/null; then
    print_error "Docker Compose non è installato"
    exit 1
fi

print_success "✅ Prerequisiti verificati"

# Step 1: Setup SSL
print_status "🔐 Step 1: Setup SSL..."
if [ -f "$SCRIPT_DIR/scripts/setup-ssl.sh" ]; then
    chmod +x "$SCRIPT_DIR/scripts/setup-ssl.sh"
    "$SCRIPT_DIR/scripts/setup-ssl.sh"
else
    print_warning "⚠️ Script SSL non trovato, saltando..."
fi

# Step 2: Setup Firewall
print_status "🔥 Step 2: Setup Firewall..."
if [ -f "$SCRIPT_DIR/scripts/setup-firewall.sh" ]; then
    chmod +x "$SCRIPT_DIR/scripts/setup-firewall.sh"
    "$SCRIPT_DIR/scripts/setup-firewall.sh"
else
    print_warning "⚠️ Script firewall non trovato, saltando..."
fi

# Step 3: Build frontend
print_status "⚛️ Step 3: Build frontend..."
cd "$PROJECT_ROOT"

# Crea directory per il build
mkdir -p frontend-build

# Build del frontend
print_status "🔨 Building frontend..."
docker-compose --profile build up frontend-builder

print_success "✅ Frontend build completato"

# Step 4: Avvio servizi
print_status "🐳 Step 4: Avvio servizi Docker..."

# Ferma servizi esistenti
print_status "🛑 Fermando servizi esistenti..."
docker-compose down 2>/dev/null || true

# Avvia servizi
print_status "🚀 Avviando servizi..."
docker-compose up -d

# Attendi avvio
print_status "⏳ Attendo avvio servizi..."
sleep 15

# Step 5: Verifica servizi
print_status "🧪 Step 5: Verifica servizi..."
if [ -f "$SCRIPT_DIR/test.sh" ]; then
    chmod +x "$SCRIPT_DIR/test.sh"
    "$SCRIPT_DIR/test.sh"
else
    print_warning "⚠️ Script test non trovato"
fi

# Step 6: Configurazione cron per rinnovo SSL
print_status "⏰ Step 6: Configurazione rinnovo automatico SSL..."
(crontab -l 2>/dev/null; echo "0 12 * * * /usr/bin/certbot renew --quiet && cd $PROJECT_ROOT && docker-compose restart reverse-proxy") | crontab -

print_success "🎉 Deploy completato!"
print_status "📋 Riepilogo:"
print_status "   • Frontend: https://$DOMAIN"
print_status "   • API: https://$DOMAIN/api"
print_status "   • MQTT: localhost:1883 (solo VPN)"
print_status "   • WebSocket: localhost:9001 (solo VPN)"
print_status ""
print_status "📋 Comandi utili:"
print_status "   • Stato servizi: docker-compose ps"
print_status "   • Log servizi: docker-compose logs -f"
print_status "   • Riavvia servizi: docker-compose restart"
print_status "   • Ferma servizi: docker-compose down"
print_status "   • Test funzionali: $SCRIPT_DIR/test.sh" 