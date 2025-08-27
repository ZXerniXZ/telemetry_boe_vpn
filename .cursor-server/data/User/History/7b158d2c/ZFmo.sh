#!/bin/bash

# Script per fermare tutti i servizi del progetto Telemetry BOE
# Architettura: Frontend pubblico HTTPS + Backend VPN + MQTT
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

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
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

# Mostra stato attuale
print_status "📊 Stato servizi prima dello stop:"
docker-compose ps

# Ferma e rimuove i container
print_status "🔄 Fermando container..."
docker-compose down

# Verifica che tutti i container siano fermati
if docker-compose ps 2>/dev/null | grep -q "Up"; then
    print_warning "⚠️  Alcuni container potrebbero essere ancora in esecuzione."
    print_status "📋 Container ancora attivi:"
    docker-compose ps 2>/dev/null || true
else
    print_success "✅ Tutti i container fermati con successo!"
fi

# Opzioni avanzate (commentate per sicurezza)
print_status "📋 Opzioni avanzate disponibili:"
print_status "  • Rimozione immagini: docker-compose down --rmi all"
print_status "  • Rimozione volumi: docker-compose down -v"
print_status "  • Rimozione completa: docker-compose down -v --rmi all"

print_success "🎉 Tutti i servizi sono stati fermati!"
print_status ""
print_status "📋 Prossimi passi:"
print_status "  • Riavvia servizi: ./start_docker_services.sh"
print_status "  • Rollback rapido: git checkout main && docker-compose up -d"
print_status "  • Verifica stato: docker-compose ps"
print_status ""
print_status "🔐 Note di sicurezza:"
print_status "  • Firewall UFW rimane attivo"
print_status "  • Certificati SSL rimangono validi"
print_status "  • Configurazioni VPN rimangono intatte" 