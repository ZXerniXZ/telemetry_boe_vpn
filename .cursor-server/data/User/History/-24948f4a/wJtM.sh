#!/bin/bash

# Script ibrido per avviare i servizi del progetto Telemetry BOE
# MQTT in container, Backend e Frontend locali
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
    if [ ! -z "$BACKEND_PID" ]; then
        kill $BACKEND_PID 2>/dev/null || true
        print_status "Backend fermato"
    fi
    if [ ! -z "$FRONTEND_PID" ]; then
        kill $FRONTEND_PID 2>/dev/null || true
        print_status "Frontend fermato"
    fi
    print_status "Fermando container MQTT..."
    docker-compose -f docker-compose.hybrid.yml down 2>/dev/null || true
    exit 0
}

# Trap per gestire Ctrl+C
trap cleanup SIGINT SIGTERM

# Verifica che siamo nella directory corretta
if [ ! -d "telemetry_boe_backend" ] || [ ! -d "telemetry_boe_frontend" ]; then
    print_error "Directory del progetto non trovate. Assicurati di essere nella root del progetto."
    exit 1
fi

# Verifica che Docker sia installato
if ! command -v docker &> /dev/null; then
    print_error "Docker non è installato. Installa Docker per utilizzare il server MQTT."
    exit 1
fi

print_status "🚀 Avvio servizi Telemetry BOE (Hybrid Mode)..."

# 1. Avvia solo MQTT in container
print_status "📦 Avvio MQTT Server in container..."
docker-compose -f docker-compose.hybrid.yml up -d

print_success "Server MQTT avviato in container"

# Attendiamo che MQTT sia pronto
sleep 3

# 2. Setup Backend Python locale
print_status "📦 Configurazione Backend Python locale..."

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

print_status "Avvio Backend Python locale: $BACKEND_MAIN"

# Avvia il backend con uvicorn sulla porta 8001
uvicorn $BACKEND_MAIN:app --host 0.0.0.0 --port 8001 --reload &
BACKEND_PID=$!
print_success "Backend avviato localmente sulla porta 8001 (PID: $BACKEND_PID)"

# Torna alla root
cd ..

# 3. Setup Frontend React locale
print_status "📦 Configurazione Frontend React locale..."

cd telemetry_boe_frontend

# Verifica se node_modules esiste
if [ ! -d "node_modules" ]; then
    print_warning "node_modules non trovato. Installazione dipendenze..."
    npm install
    print_success "Dipendenze Node.js installate"
fi

print_status "Avvio Frontend React locale..."

# Avvia il frontend in background con host 0.0.0.0
npm run dev -- --host 0.0.0.0 &
FRONTEND_PID=$!
print_success "Frontend avviato localmente (PID: $FRONTEND_PID)"

# Torna alla root
cd ..

# 4. Attendi un po' per l'avvio
print_status "⏳ Attendo l'avvio dei servizi..."
sleep 5

# 5. Verifica che i servizi siano attivi
print_status "🔍 Verifica stato servizi..."

# Verifica MQTT in container
if docker ps | grep -q "telemetry_mqtt"; then
    print_success "Server MQTT container attivo"
else
    print_warning "Server MQTT container potrebbe non essere attivo"
fi

# Verifica MQTT (porta 1883)
if nc -z localhost 1883 2>/dev/null; then
    print_success "Server MQTT raggiungibile su localhost:1883"
else
    print_warning "Server MQTT potrebbe non essere ancora pronto"
fi

# Verifica backend (porta 8001)
if curl -s http://localhost:8001 > /dev/null 2>&1; then
    print_success "Backend attivo su http://localhost:8001"
else
    print_warning "Backend potrebbe non essere ancora pronto"
fi

# Verifica frontend (prova porte 5173 e 5174)
FRONTEND_PORT=""
if curl -s http://localhost:5173 > /dev/null 2>&1; then
    FRONTEND_PORT="5173"
    print_success "Frontend attivo su http://localhost:5173"
elif curl -s http://localhost:5174 > /dev/null 2>&1; then
    FRONTEND_PORT="5174"
    print_success "Frontend attivo su http://localhost:5174"
else
    print_warning "Frontend potrebbe non essere ancora pronto"
fi

print_success "🎉 Tutti i servizi sono stati avviati (Hybrid Mode)!"
print_status "📡 MQTT: localhost:1883 (Container)"
print_status "🌐 MQTT WebSocket: localhost:9001 (Container)"
if [ ! -z "$FRONTEND_PORT" ]; then
    print_status "📱 Frontend: http://localhost:$FRONTEND_PORT (Locale)"
else
    print_status "📱 Frontend: Porta non rilevata automaticamente (Locale)"
fi
print_status "🔧 Backend: http://localhost:8001 (Locale)"
print_status ""
print_status "🐳 MQTT gira in container, Backend e Frontend localmente"
print_status "Premi Ctrl+C per fermare tutti i servizi"

# Mantieni lo script attivo
wait 