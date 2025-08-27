#!/bin/bash

# Script per gestire i servizi Telemetry BOE con Docker Compose
# Autore: Assistant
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

# Funzione per mostrare l'uso
show_usage() {
    echo "Uso: $0 {start|stop|restart|status|logs|build|clean}"
    echo ""
    echo "Comandi disponibili:"
    echo "  start   - Avvia tutti i servizi"
    echo "  stop    - Ferma tutti i servizi"
    echo "  restart - Riavvia tutti i servizi"
    echo "  status  - Mostra lo stato dei servizi"
    echo "  logs    - Mostra i log dei servizi"
    echo "  build   - Ricostruisce le immagini Docker"
    echo "  clean   - Rimuove container, volumi e immagini"
    echo ""
}

# Funzione per verificare Docker
check_docker() {
    if ! command -v docker &> /dev/null; then
        print_error "Docker non è installato"
        exit 1
    fi
    
    if ! command -v docker-compose &> /dev/null; then
        print_error "Docker Compose non è installato"
        exit 1
    fi
}

# Funzione per avviare i servizi
start_services() {
    print_status "🚀 Avvio servizi Telemetry BOE con Docker Compose..."
    docker-compose up -d
    print_success "Servizi avviati!"
    
    # Attendi un po' per l'avvio
    sleep 5
    
    # Mostra lo stato
    show_status
}

# Funzione per fermare i servizi
stop_services() {
    print_status "🛑 Fermata servizi Telemetry BOE..."
    docker-compose down
    print_success "Servizi fermati!"
}

# Funzione per riavviare i servizi
restart_services() {
    print_status "🔄 Riavvio servizi Telemetry BOE..."
    docker-compose restart
    print_success "Servizi riavviati!"
    
    # Mostra lo stato
    show_status
}

# Funzione per mostrare lo stato
show_status() {
    print_status "📊 Stato dei servizi:"
    echo ""
    docker-compose ps
    echo ""
    
    # Verifica connessioni
    print_status "🔍 Verifica connessioni..."
    
    # MQTT
    if nc -z localhost 1883 2>/dev/null; then
        print_success "MQTT: localhost:1883 ✅"
    else
        print_warning "MQTT: localhost:1883 ❌"
    fi
    
    # MQTT WebSocket
    if nc -z localhost 9001 2>/dev/null; then
        print_success "MQTT WebSocket: localhost:9001 ✅"
    else
        print_warning "MQTT WebSocket: localhost:9001 ❌"
    fi
    
    # Backend
    if curl -s http://localhost:8001 > /dev/null 2>&1; then
        print_success "Backend: http://localhost:8001 ✅"
    else
        print_warning "Backend: http://localhost:8001 ❌"
    fi
    
    # Frontend
    if curl -s http://localhost:5173 > /dev/null 2>&1; then
        print_success "Frontend: http://localhost:5173 ✅"
    else
        print_warning "Frontend: http://localhost:5173 ❌"
    fi
    
    echo ""
    print_status "🌐 URL di accesso:"
    print_status "  Frontend: http://localhost:5173"
    print_status "  Backend API: http://localhost:8001"
    print_status "  MQTT: localhost:1883"
    print_status "  MQTT WebSocket: localhost:9001"
}

# Funzione per mostrare i log
show_logs() {
    print_status "📋 Log dei servizi:"
    docker-compose logs -f
}

# Funzione per costruire le immagini
build_images() {
    print_status "🔨 Costruzione immagini Docker..."
    docker-compose build --no-cache
    print_success "Immagini costruite!"
}

# Funzione per pulire tutto
clean_all() {
    print_warning "⚠️  Questa operazione rimuoverà tutti i container, volumi e immagini!"
    read -p "Sei sicuro? (y/N): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        print_status "🧹 Pulizia completa..."
        docker-compose down -v --rmi all
        print_success "Pulizia completata!"
    else
        print_status "Operazione annullata"
    fi
}

# Controllo principale
case "$1" in
    start)
        check_docker
        start_services
        ;;
    stop)
        check_docker
        stop_services
        ;;
    restart)
        check_docker
        restart_services
        ;;
    status)
        check_docker
        show_status
        ;;
    logs)
        check_docker
        show_logs
        ;;
    build)
        check_docker
        build_images
        ;;
    clean)
        check_docker
        clean_all
        ;;
    *)
        show_usage
        exit 1
        ;;
esac 