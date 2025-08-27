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

# Script per avviare tutti i servizi del progetto Telemetry BOE

echo -e "${BLUE}[INFO]${NC} 🚀 Avvio servizi Telemetry BOE..."

# Ferma eventuali servizi esistenti
print_info "🛑 Fermando servizi esistenti..."
docker-compose down 2>/dev/null || true
pkill -f "uvicorn.*fetch_boe.api_server" 2>/dev/null || true
pkill -f "vite.*--host" 2>/dev/null || true
pkill -f "node.*mqtt-proxy" 2>/dev/null || true

# 1. Avvio Server MQTT
print_info "📦 Configurazione MQTT Server..."
print_info "Avvio server MQTT con Docker Compose..."
cd telemetry_boe_backend/docker/mqttTest
docker-compose up -d &
MQTT_PID=$!
cd ../..
sleep 3

if cd telemetry_boe_backend/docker/mqttTest && docker-compose ps | grep -q "Up"; then
    cd ../..
    print_success "Server MQTT avviato (PID: $MQTT_PID)"
else
    cd ../..
    print_error "Errore nell'avvio del server MQTT"
    exit 1
fi

# 2. Avvio Proxy MQTT
print_info "📦 Configurazione Proxy MQTT..."
print_info "Avvio proxy MQTT WebSocket..."
node mqtt-proxy.js &
PROXY_PID=$!
sleep 2

if ps -p $PROXY_PID > /dev/null; then
    print_success "Proxy MQTT avviato (PID: $PROXY_PID)"
else
    print_error "Errore nell'avvio del proxy MQTT"
    exit 1
fi

# 3. Avvio Backend Python
print_info "📦 Configurazione Backend Python..."
print_info "Avvio Backend Python con uvicorn: fetch_boe.api_server"

# Verifica se docker-compose è installato
if ! command -v docker-compose &> /dev/null; then
    print_error "docker-compose non è installato"
    exit 1
fi

cd telemetry_boe_backend
source AmbV/venvAresDesktop/bin/activate
uvicorn fetch_boe.api_server:app --host 0.0.0.0 --port 8001 --reload &
BACKEND_PID=$!
cd ..

sleep 3
if ps -p $BACKEND_PID > /dev/null; then
    print_success "Backend avviato con uvicorn sulla porta 8001 (PID: $BACKEND_PID)"
else
    print_error "Errore nell'avvio del backend"
    exit 1
fi

# 4. Avvio Frontend React
print_info "📦 Configurazione Frontend React..."
print_info "Avvio Frontend React..."

cd telemetry_boe_frontend
npm run dev &
FRONTEND_PID=$!
cd ..

sleep 5
if ps -p $FRONTEND_PID > /dev/null; then
    print_success "Frontend avviato con host 0.0.0.0 (PID: $FRONTEND_PID)"
else
    print_error "Errore nell'avvio del frontend"
    exit 1
fi

print_info "⏳ Attendo l'avvio dei servizi..."
sleep 5

# Verifica stato servizi
print_info "🔍 Verifica stato servizi..."

# Verifica MQTT
if curl -s http://localhost:1883 > /dev/null 2>&1 || netstat -tlnp 2>/dev/null | grep -q ":1883"; then
    print_success "Server MQTT attivo su localhost:1883"
else
    print_warning "Server MQTT non raggiungibile su localhost:1883"
fi

# Verifica MQTT WebSocket
if curl -s http://localhost:9001 > /dev/null 2>&1 || netstat -tlnp 2>/dev/null | grep -q ":9001"; then
    print_success "Server MQTT WebSocket attivo su localhost:9001"
else
    print_warning "Server MQTT WebSocket non raggiungibile su localhost:9001"
fi

# Verifica Proxy MQTT
if curl -s http://localhost:8081 > /dev/null 2>&1 || netstat -tlnp 2>/dev/null | grep -q ":8081"; then
    print_success "Proxy MQTT attivo su localhost:8081"
else
    print_warning "Proxy MQTT non raggiungibile su localhost:8081"
fi

# Verifica Backend
if curl -s http://localhost:8001 > /dev/null 2>&1; then
    print_success "Backend attivo su http://localhost:8001"
else
    print_warning "Backend non raggiungibile su http://localhost:8001"
fi

# Verifica Frontend
if curl -s http://localhost:5173 > /dev/null 2>&1; then
    print_success "Frontend attivo su http://localhost:5173"
else
    print_warning "Frontend non raggiungibile su http://localhost:5173"
fi

print_success "🎉 Tutti i servizi sono stati avviati!"
print_info "📡 MQTT: localhost:1883"
print_info "🌐 MQTT WebSocket: localhost:9001"
print_info "🔗 Proxy MQTT: localhost:8081"
print_info "📱 Frontend: http://localhost:5173"
print_info "🔧 Backend: http://localhost:8001"
print_info ""
print_info "Premi Ctrl+C per fermare tutti i servizi"

# Mantieni lo script in esecuzione
wait 