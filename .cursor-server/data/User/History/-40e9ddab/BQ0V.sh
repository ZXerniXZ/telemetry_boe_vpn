#!/bin/bash

# Script per disconnettere la VPN
# Autore: Sistema di Telemetria
# Data: $(date)

VPN_CONFIG="buoystage.ovpn"
PID_FILE="/var/run/openvpn.pid"

echo "=== VPN Disconnection Script ==="
echo "Data: $(date)"
echo ""

# Controlla se la VPN è connessa
if ! pgrep -f "openvpn.*$VPN_CONFIG" > /dev/null; then
    echo "ℹ️  VPN non è connessa."
    exit 0
fi

echo "🔌 Disconnessione dalla VPN..."

# Trova il PID del processo OpenVPN
VPN_PID=$(pgrep -f "openvpn.*$VPN_CONFIG")

if [ -n "$VPN_PID" ]; then
    echo "📋 PID trovato: $VPN_PID"
    
    # Termina il processo OpenVPN
    sudo kill $VPN_PID
    
    # Aspetta che il processo termini
    sleep 2
    
    # Controlla se il processo è ancora attivo
    if pgrep -f "openvpn.*$VPN_CONFIG" > /dev/null; then
        echo "⚠️  Forzando la terminazione..."
        sudo kill -9 $VPN_PID
        sleep 1
    fi
    
    # Rimuovi il file PID se esiste
    if [ -f "$PID_FILE" ]; then
        sudo rm -f "$PID_FILE"
    fi
    
    echo "✅ VPN disconnessa con successo!"
    echo ""
    echo "📊 Stato rete:"
    echo "   - Interfacce attive:"
    ip addr show | grep -E "^[0-9]+:" | awk '{print $2}' | sed 's/://'
    echo ""
    echo "Per riconnettere: ./connect_vpn.sh"
else
    echo "❌ ERRORE: Impossibile trovare il processo VPN!"
    exit 1
fi 