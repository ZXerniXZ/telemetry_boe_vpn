#!/bin/bash

# Script per fermare tutti i servizi del progetto Telemetry BOE
# Autore: Assistant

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

print_status "🛑 Fermando tutti i servizi Telemetry BOE..."

# Ferma server MQTT (Docker)
print_status "Fermando server MQTT..."
cd telemetry_boe_backend/docker/mqttTest
docker-compose down 2>/dev/null && print_success "Server MQTT fermato" || print_warning "Server MQTT non trovato"
cd ../..

# Ferma processi uvicorn (backend)
print_status "Fermando backend uvicorn..."
pkill -f "uvicorn.*8001" 2>/dev/null && print_success "Backend fermato" || print_warning "Backend non trovato"

# Ferma processi npm (frontend)
print_status "Fermando frontend npm..."
pkill -f "npm.*dev" 2>/dev/null && print_success "Frontend fermato" || print_warning "Frontend non trovato"

# Ferma processi vite
print_status "Fermando processi vite..."
pkill -f "vite" 2>/dev/null && print_success "Processi vite fermati" || print_warning "Processi vite non trovati"

# Ferma processi node per il frontend
print_status "Fermando processi node..."
pkill -f "node.*telemetry_boe_frontend" 2>/dev/null && print_success "Processi node fermati" || print_warning "Processi node non trovati"

print_success "✅ Tutti i servizi sono stati fermati!" 