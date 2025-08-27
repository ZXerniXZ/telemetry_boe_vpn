#!/bin/bash

# Script di build ottimizzato per ambienti VPN
# Utilizza configurazioni speciali per aggirare problemi di rete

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

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

print_status "🔧 Build ottimizzato per ambiente VPN..."

# Ferma eventuali container esistenti
print_status "Fermando container esistenti..."
docker-compose down 2>/dev/null || true

# Verifica configurazione DNS
print_status "Verificando configurazione DNS..."
if ! nslookup pypi.org 8.8.8.8 >/dev/null 2>&1; then
    print_error "Problemi DNS rilevati. Provo con configurazioni alternative..."
fi

# Build del backend con network host (aggira problemi VPN)
print_status "🐍 Building backend con network host..."
if docker build --network=host \
    --build-arg HTTP_PROXY=${HTTP_PROXY:-} \
    --build-arg HTTPS_PROXY=${HTTPS_PROXY:-} \
    --build-arg NO_PROXY=${NO_PROXY:-} \
    -t telemetry_backend:latest \
    telemetry_boe_backend/; then
    print_success "Backend build completato"
else
    print_error "Build backend fallito, provo con configurazioni alternative..."
    # Retry con configurazioni diverse
    docker build --network=host \
        --build-arg HTTP_PROXY=${HTTP_PROXY:-} \
        --build-arg HTTPS_PROXY=${HTTPS_PROXY:-} \
        --build-arg NO_PROXY=${NO_PROXY:-} \
        --add-host=pypi.org:151.101.1.63 \
        --add-host=files.pythonhosted.org:151.101.1.63 \
        -t telemetry_backend:latest \
        telemetry_boe_backend/ || exit 1
    print_success "Backend build completato (retry)"
fi

# Build del frontend con network host
print_status "⚛️ Building frontend con network host..."
if docker build --network=host \
    --build-arg HTTP_PROXY=${HTTP_PROXY:-} \
    --build-arg HTTPS_PROXY=${HTTPS_PROXY:-} \
    --build-arg NO_PROXY=${NO_PROXY:-} \
    -t telemetry_frontend:latest \
    telemetry_boe_frontend/; then
    print_success "Frontend build completato"
else
    print_error "Build frontend fallito, provo con configurazioni alternative..."
    # Retry con configurazioni diverse
    docker build --network=host \
        --build-arg HTTP_PROXY=${HTTP_PROXY:-} \
        --build-arg HTTPS_PROXY=${HTTPS_PROXY:-} \
        --build-arg NO_PROXY=${NO_PROXY:-} \
        --add-host=registry.npmjs.org:104.16.16.35 \
        --add-host=npm.pkg.github.com:140.82.112.26 \
        -t telemetry_frontend:latest \
        telemetry_boe_frontend/ || exit 1
    print_success "Frontend build completato (retry)"
fi

print_success "🎉 Build completato con successo!"
print_status "Ora puoi avviare i servizi con: docker-compose up -d" 