#!/bin/bash

# Colori per output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Funzioni di utilità
print_info() {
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

echo -e "${BLUE}[INFO]${NC} 🛑 Fermando tutti i servizi Telemetry BOE..."

# Ferma server MQTT
print_info "Fermando server MQTT..."
cd telemetry_boe_backend/docker/mqttTest
docker-compose down 2>/dev/null && print_success "Server MQTT fermato" || print_warning "Server MQTT non trovato"
cd ../..

# Ferma backend uvicorn
print_info "Fermando backend uvicorn..."
pkill -f "uvicorn.*fetch_boe.api_server" 2>/dev/null && print_success "Backend fermato" || print_warning "Backend non trovato"

# Ferma frontend npm
print_info "Fermando frontend npm..."
pkill -f "vite.*--host" 2>/dev/null && print_success "Frontend fermato" || print_warning "Frontend non trovato"

# Ferma processi vite
print_info "Fermando processi vite..."
pkill -f "vite" 2>/dev/null && print_success "Processi vite fermati" || print_warning "Processi vite non trovati"

# Ferma processi node
print_info "Fermando processi node..."
pkill -f "node.*mqtt-proxy" 2>/dev/null && print_success "Proxy MQTT fermato" || print_warning "Proxy MQTT non trovato"

# Ferma altri processi node generici
pkill -f "node.*dev" 2>/dev/null && print_success "Processi node fermati" || print_warning "Processi node non trovati"

print_success "✅ Tutti i servizi sono stati fermati!" 