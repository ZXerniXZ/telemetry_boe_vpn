#!/bin/bash

# Script per configurare il firewall UFW per Telemetry BOE
# Autore: Assistant
# Data: $(date)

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

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Verifica che UFW sia installato
if ! command -v ufw &> /dev/null; then
    print_status "📦 Installazione UFW..."
    apt-get update
    apt-get install -y ufw
fi

print_status "🛡️  Configurazione firewall UFW per Telemetry BOE"

# Reset configurazione UFW
print_status "🔄 Reset configurazione UFW..."
ufw --force reset

# Imposta policy di default
print_status "⚙️  Imposta policy di default..."
ufw default deny incoming
ufw default allow outgoing

# Abilita SSH (porta 22) - IMPORTANTE per non perdere accesso
print_status "🔑 Abilita SSH (porta 22)..."
ufw allow 22/tcp
print_warning "⚠️  IMPORTANTE: Mantieni SSH abilitato per non perdere accesso al server!"

# Abilita porte per servizi web
print_status "🌐 Abilita porte web..."
ufw allow 80/tcp   # HTTP
ufw allow 443/tcp  # HTTPS

# Abilita porte per MQTT (se necessario dall'esterno)
print_status "📡 Configurazione MQTT..."
read -p "Vuoi esporre MQTT pubblicamente? (y/N): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    ufw allow 1883/tcp  # MQTT
    ufw allow 9001/tcp  # MQTT WebSocket
    print_warning "⚠️  MQTT esposto pubblicamente - assicurati di configurare autenticazione!"
else
    print_status "✅ MQTT non esposto pubblicamente (raccomandato)"
fi

# Abilita porte per Docker (se necessario)
print_status "🐳 Configurazione Docker..."
read -p "Vuoi esporre Docker daemon? (y/N): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    ufw allow 2375/tcp  # Docker daemon (non sicuro)
    ufw allow 2376/tcp  # Docker daemon TLS
    print_warning "⚠️  Docker daemon esposto - configura TLS per sicurezza!"
else
    print_status "✅ Docker daemon non esposto (raccomandato)"
fi

# Configurazione rate limiting per API
print_status "🚦 Configurazione rate limiting..."
ufw limit 22/tcp   # Rate limit SSH
ufw limit 80/tcp   # Rate limit HTTP
ufw limit 443/tcp  # Rate limit HTTPS

# Abilita logging
print_status "📋 Abilita logging..."
ufw logging on

# Mostra configurazione
print_status "📊 Configurazione UFW:"
ufw status verbose

# Conferma attivazione
print_status "🚀 Attivazione firewall..."
read -p "Vuoi attivare il firewall ora? (y/N): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    ufw --force enable
    print_success "✅ Firewall UFW attivato!"
else
    print_warning "⚠️  Firewall non attivato. Esegui 'ufw enable' quando sei pronto."
fi

print_success "🎉 Configurazione firewall completata!"
print_status "📋 Comandi utili:"
print_status "  • Stato firewall: ufw status"
print_status "  • Log firewall: tail -f /var/log/ufw.log"
print_status "  • Disabilita firewall: ufw disable"
print_status "  • Abilita firewall: ufw enable" 