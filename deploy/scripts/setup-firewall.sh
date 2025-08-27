#!/bin/bash

# Script per configurazione firewall UFW
# Autore: DevOps/SRE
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

print_status "🔥 Configurazione firewall UFW"

# Verifica che UFW sia installato
if ! command -v ufw &> /dev/null; then
    print_status "📦 Installazione UFW..."
    apt-get update
    apt-get install -y ufw
fi

# Reset configurazione UFW
print_status "🔄 Reset configurazione UFW..."
ufw --force reset

# Imposta policy di default
print_status "⚙️ Imposta policy di default..."
ufw default deny incoming
ufw default allow outgoing

# Abilita SSH (porta 22)
print_status "🔓 Abilita SSH (porta 22)..."
ufw allow 22/tcp

# Abilita HTTP e HTTPS
print_status "🌐 Abilita HTTP (porta 80) e HTTPS (porta 443)..."
ufw allow 80/tcp
ufw allow 443/tcp

# Abilita MQTT solo per client VPN (opzionale)
print_status "📡 Abilita MQTT (porta 1883) solo per subnet VPN..."
ufw allow from 10.8.0.0/16 to any port 1883
ufw allow from 10.19.0.0/16 to any port 1883

# Abilita WebSocket MQTT solo per client VPN
print_status "🔌 Abilita WebSocket MQTT (porta 9001) solo per subnet VPN..."
ufw allow from 10.8.0.0/16 to any port 9001
ufw allow from 10.19.0.0/16 to any port 9001

# Abilita Docker (se necessario)
print_status "🐳 Abilita traffico Docker interno..."
ufw allow in on docker0
ufw allow out on docker0

# Abilita traffico tra container
print_status "🔗 Abilita traffico tra container..."
ufw allow in on br-5ec49d538366
ufw allow out on br-5ec49d538366
ufw allow in on br-086aa6f348ea
ufw allow out on br-086aa6f348ea

# Abilita UFW
print_status "✅ Abilita UFW..."
ufw --force enable

# Mostra stato
print_status "📊 Stato firewall:"
ufw status verbose

print_success "🎉 Configurazione firewall completata!"
print_warning "⚠️  Assicurati di avere accesso SSH prima di abilitare UFW!"
print_status "📋 Comandi utili:"
print_status "   • Stato: ufw status"
print_status "   • Disabilita: ufw disable"
print_status "   • Log: ufw status numbered" 