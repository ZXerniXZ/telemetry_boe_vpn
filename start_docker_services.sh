#!/bin/bash

# Script per avviare tutti i servizi del progetto Telemetry BOE con Docker Compose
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

print_status "🚀 Avvio servizi Telemetry BOE con Docker Compose..."

# Ferma eventuali container esistenti
print_status "🛑 Fermando eventuali container esistenti..."
docker-compose down 2>/dev/null || true

# Costruisci le immagini con configurazioni VPN-friendly
print_status "🔨 Costruzione delle immagini Docker (VPN-optimized)..."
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
sleep 10

# Verifica lo stato dei servizi
print_status "🔍 Verifica stato servizi..."

# Controlla se i container sono in esecuzione
if docker-compose ps | grep -q "Up"; then
    print_success "I servizi sono stati avviati con successo!"
else
    print_warning "Alcuni servizi potrebbero non essere avviati correttamente."
fi

# Mostra i log più recenti
print_status "📄 Log più recenti:"
docker-compose logs --tail=10

print_success "🎉 Setup completato!"
print_status "📡 MQTT: localhost:1883 (WebSocket: localhost:9001)"
print_status "🔧 Backend: http://localhost:8001"
print_status "📱 Frontend: http://localhost:5173"
print_status ""
print_status "Comandi utili:"
print_status "  • Visualizza logs: docker-compose logs -f"
print_status "  • Ferma servizi: docker-compose down"
print_status "  • Riavvia servizi: docker-compose restart"
print_status "  • Stato servizi: docker-compose ps" 