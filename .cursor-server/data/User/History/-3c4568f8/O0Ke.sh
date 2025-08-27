#!/bin/bash

# Script per fermare i servizi ibridi del progetto Telemetry BOE
# Autore: Assistant
# Data: $(date)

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

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

print_status "🛑 Fermando servizi Telemetry BOE (Hybrid Mode)..."

# Ferma i processi Python (backend) - uvicorn
print_status "Fermando processi backend Python..."
pkill -f "uvicorn.*api_server" 2>/dev/null || true
pkill -f "python.*uvicorn" 2>/dev/null || true

# Ferma i processi Node.js (frontend) - vite
print_status "Fermando processi frontend Node.js..."
pkill -f "vite" 2>/dev/null || true
pkill -f "npm.*dev" 2>/dev/null || true

# Ferma il container MQTT
print_status "Fermando container MQTT..."
docker-compose -f docker-compose.hybrid.yml down 2>/dev/null || true

# Verifica che le porte siano libere
print_status "Verificando che le porte siano libere..."

if ! nc -z localhost 8001 2>/dev/null; then
    print_success "Porta 8001 (Backend) libera"
else
    print_error "Porta 8001 ancora occupata"
fi

if ! nc -z localhost 5173 2>/dev/null; then
    print_success "Porta 5173 (Frontend) libera"
else
    print_error "Porta 5173 ancora occupata"
fi

if ! nc -z localhost 1883 2>/dev/null; then
    print_success "Porta 1883 (MQTT) libera"
else
    print_error "Porta 1883 ancora occupata"
fi

print_success "🎉 Servizi ibridi fermati!"
print_status "Per riavviare: ./start_hybrid_services.sh" 