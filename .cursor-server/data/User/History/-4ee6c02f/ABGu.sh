#!/bin/bash

# Script per avviare tutti i servizi del progetto Telemetry BOE
# Configurato per VPN (10.8.0.9)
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

# Funzione per pulire i processi alla chiusura
cleanup() {
    print_status "Interruzione rilevata, pulendo i processi..."
    if [ ! -z "$MQTT_PID" ]; then
        cd telemetry_boe_backend/docker/mqttTest
        docker-compose down 2>/dev/null || true
        cd ../..
        print_status "Server MQTT fermato"
    fi
    if [ ! -z "$BACKEND_PID" ]; then
        kill $BACKEND_PID 2>/dev/null || true
        print_status "Backend fermato"
    fi
    if [ ! -z "$FRONTEND_PID" ]; then
        kill $FRONTEND_PID 2>/dev/null || true
        print_status "Frontend fermato"
    fi
    exit 0
}

# Trap per gestire Ctrl+C
trap cleanup SIGINT SIGTERM

# Verifica che siamo nella directory corretta
if [ ! -d "telemetry_boe_backend" ] || [ ! -d "telemetry_boe_frontend" ]; then
    print_error "Directory del progetto non trovate. Assicurati di essere nella root del progetto."
    exit 1
fi

print_status "🚀 Avvio servizi Telemetry BOE..."

# 0. Setup MQTT Server (Docker)
print_status "📦 Configurazione MQTT Server..."

cd telemetry_boe_backend/docker/mqttTest

# Verifica se Docker è installato
if ! command -v docker &> /dev/null; then
    print_error "Docker non è installato. Installa Docker per utilizzare il server MQTT."
    exit 1
fi

# Verifica se Docker Compose è installato
if ! command -v docker-compose &> /dev/null; then
    print_error "Docker Compose non è installato. Installa Docker Compose per utilizzare il server MQTT."
    exit 1
fi

# Avvia il server MQTT con Docker Compose
print_status "Avvio server MQTT con Docker Compose..."
docker-compose up -d &
MQTT_PID=$!
print_success "Server MQTT avviato (PID: $MQTT_PID)"

# Torna alla root del progetto
cd /root

# 1. Setup Backend Python
print_status "📦 Configurazione Backend Python..."

cd telemetry_boe_backend

# Verifica se esiste l'ambiente virtuale
if [ ! -d "venv" ]; then
    print_warning "Ambiente virtuale non trovato. Creazione in corso..."
    python3 -m venv venv
    print_success "Ambiente virtuale creato"
fi

# Attiva l'ambiente virtuale
source venv/bin/activate

# Installa dipendenze se necessario
if [ ! -f "venv/pyvenv.cfg" ] || [ ! -d "venv/lib" ]; then
    print_warning "Installazione dipendenze Python..."
    pip install -r requirements.txt
    print_success "Dipendenze Python installate"
fi

# Cerca il file principale del backend
BACKEND_MAIN=""
if [ -f "fetch_boe/api_server.py" ]; then
    BACKEND_MAIN="fetch_boe.api_server"
elif [ -f "main.py" ]; then
    BACKEND_MAIN="main"
elif [ -f "app.py" ]; then
    BACKEND_MAIN="app"
elif [ -f "server.py" ]; then
    BACKEND_MAIN="server"
else
    # Cerca in sottodirectory
    BACKEND_MAIN=$(find . -name "*.py" -not -path "./venv/*" -not -path "./.git/*" | head -1 | sed 's|^\./||' | sed 's|\.py$||' | sed 's|/|.|g')
    if [ -z "$BACKEND_MAIN" ]; then
        print_error "Nessun file Python principale trovato nel backend"
        exit 1
    fi
fi

print_status "Avvio Backend Python con uvicorn: $BACKEND_MAIN"

# Avvia il backend con uvicorn sulla porta 8001
uvicorn $BACKEND_MAIN:app --host 0.0.0.0 --port 8001 --reload &
BACKEND_PID=$!
print_success "Backend avviato con uvicorn sulla porta 8001 (PID: $BACKEND_PID)"

# Torna alla root
cd ..

# 2. Setup Frontend React
print_status "📦 Configurazione Frontend React..."

cd telemetry_boe_frontend

# Verifica se node_modules esiste
if [ ! -d "node_modules" ]; then
    print_warning "node_modules non trovato. Installazione dipendenze..."
    npm install
    print_success "Dipendenze Node.js installate"
fi

print_status "Avvio Frontend React..."

# Avvia il frontend in background con host 0.0.0.0
npm run dev -- --host 0.0.0.0 &
FRONTEND_PID=$!
print_success "Frontend avviato con host 0.0.0.0 (PID: $FRONTEND_PID)"

# Torna alla root
cd ..

# 3. Attendi un po' per l'avvio
print_status "⏳ Attendo l'avvio dei servizi..."
sleep 3

# 4. Verifica che i servizi siano attivi
print_status "🔍 Verifica stato servizi..."

# Verifica MQTT (porta 1883)
if nc -z 10.8.0.9 1883 2>/dev/null; then
    print_success "Server MQTT attivo su 10.8.0.9:1883"
else
    print_warning "Server MQTT potrebbe non essere ancora pronto"
fi

# Verifica MQTT WebSocket (porta 9001)
if nc -z 10.8.0.9 9001 2>/dev/null; then
    print_success "Server MQTT WebSocket attivo su 10.8.0.9:9001"
else
    print_warning "Server MQTT WebSocket potrebbe non essere ancora pronto"
fi

# Verifica backend (porta 8001)
if curl -s http://10.8.0.9:8001 > /dev/null 2>&1; then
    print_success "Backend attivo su http://10.8.0.9:8001"
else
    print_warning "Backend potrebbe non essere ancora pronto"
fi

# Verifica frontend (prova porte 5173 e 5174)
FRONTEND_PORT=""
if curl -s http://10.8.0.9:5173 > /dev/null 2>&1; then
    FRONTEND_PORT="5173"
    print_success "Frontend attivo su http://10.8.0.9:5173"
elif curl -s http://10.8.0.9:5174 > /dev/null 2>&1; then
    FRONTEND_PORT="5174"
    print_success "Frontend attivo su http://10.8.0.9:5174"
else
    print_warning "Frontend potrebbe non essere ancora pronto"
fi

print_success "🎉 Tutti i servizi sono stati avviati!"
print_status "📡 MQTT: 10.8.0.9:1883"
print_status "🌐 MQTT WebSocket: 10.8.0.9:9001"
if [ ! -z "$FRONTEND_PORT" ]; then
    print_status "📱 Frontend: http://10.8.0.9:$FRONTEND_PORT"
else
    print_status "📱 Frontend: Porta non rilevata automaticamente"
fi
print_status "🔧 Backend: http://10.8.0.9:8001"
print_status ""
print_status "Premi Ctrl+C per fermare tutti i servizi"

# Mantieni lo script attivo
wait 