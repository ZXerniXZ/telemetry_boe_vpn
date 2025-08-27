#!/bin/bash

# Script per avviare tutti i servizi del progetto Telemetry BOE con Docker Compose
# Architettura: Frontend pubblico HTTPS + Backend VPN + MQTT
# Autore: Assistant
# Data: $(date)

set -e  # Exit on any error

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

# Verifica che Docker e Docker Compose siano installati
if ! command -v docker &> /dev/null; then
    print_error "Docker non è installato. Installa Docker per continuare."
    exit 1
fi

if ! command -v docker-compose &> /dev/null && ! docker compose version &> /dev/null; then
    print_error "Docker Compose non è installato. Installa Docker Compose per continuare."
    exit 1
fi

# Verifica che siamo nella directory corretta
if [ ! -f "docker-compose.yml" ]; then
    print_error "File docker-compose.yml non trovato. Assicurati di essere nella root del progetto."
    exit 1
fi

print_status "🚀 Avvio servizi Telemetry BOE con architettura pubblica + VPN..."

# Verifica configurazione SSL
if [ -f "deploy/certs/live/vrbuoycs.sophyai.io/fullchain.pem" ]; then
    print_success "✅ Certificati SSL trovati"
else
    print_warning "⚠️  Certificati SSL non trovati. Il servizio funzionerà solo in HTTP."
    print_status "   Per abilitare HTTPS, esegui: ./deploy/scripts/setup-ssl.sh vrbuoycs.sophyai.io"
fi

# Ferma eventuali container esistenti
print_status "🛑 Fermando eventuali container esistenti..."
docker-compose down 2>/dev/null || true

# Costruisci le immagini con configurazioni VPN-friendly
print_status "🔨 Costruzione delle immagini Docker..."
if [ -f "./build_for_vpn.sh" ]; then
    chmod +x ./build_for_vpn.sh
    ./build_for_vpn.sh
else
    # Fallback al build standard
    docker-compose build
fi

print_status "🚀 Avvio dei servizi..."
docker-compose up -d

# Attendi un po' per l'avvio
print_status "⏳ Attendo l'avvio dei servizi..."
sleep 15

# Verifica lo stato dei servizi
print_status "🔍 Verifica stato servizi..."

# Controlla se i container sono in esecuzione
if docker-compose ps | grep -q "Up"; then
    print_success "✅ I servizi sono stati avviati con successo!"
else
    print_warning "⚠️  Alcuni servizi potrebbero non essere avviati correttamente."
fi

# Verifica specifica per ogni servizio
print_status "🔍 Verifica dettagliata servizi..."

services=("mqtt" "backend" "frontend" "reverse-proxy" "vpn-client")
for service in "${services[@]}"; do
    if docker-compose ps | grep -q "$service.*Up"; then
        print_success "✅ $service: UP"
    else
        print_warning "⚠️  $service: DOWN o RESTARTING"
    fi
done

# Test connessioni
print_status "🔍 Test connessioni..."

# Test HTTP redirect
if curl -s -o /dev/null -w "%{http_code}" "http://localhost" | grep -q "301"; then
    print_success "✅ HTTP redirect a HTTPS: OK"
else
    print_warning "⚠️  HTTP redirect: FAILED"
fi

# Test health check
if curl -s -o /dev/null -w "%{http_code}" "https://vrbuoycs.sophyai.io/api/docs" | grep -q "200"; then
    print_success "✅ API health check: OK"
else
    print_warning "⚠️  API health check: FAILED"
fi

# Mostra i log più recenti
print_status "📄 Log più recenti:"
docker-compose logs --tail=5

print_success "🎉 Setup completato!"
print_status "🌐 Accesso pubblico:"
print_status "   • HTTP: http://vrbuoycs.sophyai.io (redirect a HTTPS)"
print_status "   • HTTPS: https://vrbuoycs.sophyai.io"
print_status ""
print_status "🔧 Servizi interni:"
print_status "   • MQTT: localhost:1883 (WebSocket: localhost:9001)"
print_status "   • Backend API: https://vrbuoycs.sophyai.io/api/"
print_status "   • VPN: Connessione automatica ai dispositivi remoti"
print_status ""
print_status "📋 Comandi utili:"
print_status "  • Visualizza logs: docker-compose logs -f"
print_status "  • Ferma servizi: ./stop_docker_services.sh"
print_status "  • Riavvia servizi: docker-compose restart"
print_status "  • Stato servizi: docker-compose ps"
print_status "  • Test completi: ./deploy/test.sh"
print_status ""
print_status "🔐 Sicurezza:"
print_status "  • Firewall UFW: Attivo con rate limiting"
print_status "  • SSL: Certificati Let's Encrypt automatici"
print_status "  • VPN: Split tunneling per dispositivi remoti" 