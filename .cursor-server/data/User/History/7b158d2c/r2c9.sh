#!/bin/bash

# Script per fermare tutti i servizi del progetto Telemetry BOE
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

# Verifica che siamo nella directory corretta
if [ ! -f "docker-compose.yml" ]; then
    print_error "File docker-compose.yml non trovato. Assicurati di essere nella root del progetto."
    exit 1
fi

print_status "🛑 Fermando tutti i servizi Telemetry BOE..."

# Ferma e rimuove i container
docker-compose down

# Opzionale: rimuovi anche le immagini (decommentare se necessario)
# print_status "🗑️ Rimozione immagini Docker..."
# docker-compose down --rmi all

# Opzionale: rimuovi anche i volumi (decommentare se necessario) 
# print_status "🗑️ Rimozione volumi Docker..."
# docker-compose down -v

print_success "🎉 Tutti i servizi sono stati fermati!"
print_status "Per riavviare i servizi: ./start_docker_services.sh" 