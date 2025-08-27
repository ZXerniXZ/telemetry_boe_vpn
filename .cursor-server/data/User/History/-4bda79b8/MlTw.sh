#!/bin/bash

echo "=== Configurazione Firewall UFW ==="

# Abilita UFW
ufw --force enable

# Regole di default
ufw default deny incoming
ufw default allow outgoing

# Porta SSH (importante!)
ufw allow ssh

# Porte per i servizi Telemetry BOE
echo "Apertura porte per i servizi..."
ufw allow 5173/tcp  # Frontend
ufw allow 8001/tcp  # Backend
ufw allow 1883/tcp  # MQTT
ufw allow 9001/tcp  # MQTT WebSocket

# Mostra le regole
echo ""
echo "=== Regole Firewall Attive ==="
ufw status numbered

echo ""
echo "=== Test Accesso Locale ==="
echo "Frontend: http://localhost:5173"
echo "Backend: http://localhost:8001"
echo "MQTT: localhost:1883"
echo "MQTT WebSocket: localhost:9001"

echo ""
echo "=== URL Accesso Esterno ==="
echo "Frontend: http://18.198.0.86:5173"
echo "Backend: http://18.198.0.86:8001"
echo "MQTT: 18.198.0.86:1883"
echo "MQTT WebSocket: ws://18.198.0.86:9001" 