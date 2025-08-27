#!/bin/bash

# Script per connettere alla VPN
# Autore: Sistema di Telemetria
# Data: $(date)

VPN_CONFIG="buoystage.ovpn"
VPN_LOG="/var/log/openvpn.log"
PID_FILE="/var/run/openvpn.pid"

echo "=== VPN Connection Script ==="
echo "Configurazione: $VPN_CONFIG"
echo "Data: $(date)"
echo ""

# Controlla se OpenVPN è installato
if ! command -v openvpn &> /dev/null; then
    echo "❌ ERRORE: OpenVPN non è installato!"
    echo "Installa con: apt install openvpn"
    exit 1
fi

# Controlla se il file di configurazione esiste
if [ ! -f "$VPN_CONFIG" ]; then
    echo "❌ ERRORE: File di configurazione $VPN_CONFIG non trovato!"
    exit 1
fi

# Controlla se la VPN è già connessa
if pgrep -f "openvpn.*$VPN_CONFIG" > /dev/null; then
    echo "⚠️  VPN già connessa!"
    echo "Per disconnettere: ./disconnect_vpn.sh"
    exit 0
fi

echo "🔌 Connessione alla VPN..."
echo "Server: $(grep '^remote' $VPN_CONFIG | awk '{print $2 ":" $3}')"
echo ""

# Crea directory per i log se non esiste
sudo mkdir -p /var/log

# Avvia OpenVPN in background
sudo openvpn \
    --config "$VPN_CONFIG" \
    --daemon \
    --log "$VPN_LOG" \
    --writepid "$PID_FILE" \
    --auth-nocache \
    --verb 3

# Aspetta un momento per la connessione
sleep 3

# Controlla se la connessione è riuscita
if pgrep -f "openvpn.*$VPN_CONFIG" > /dev/null; then
    echo "✅ VPN connessa con successo!"
    echo "📊 Informazioni connessione:"
    echo "   - Log: $VPN_LOG"
    echo "   - PID: $PID_FILE"
    echo ""
    
    # Mostra l'IP della VPN
    if ip addr show tun0 > /dev/null 2>&1; then
        VPN_IP=$(ip addr show tun0 | grep 'inet ' | awk '{print $2}' | cut -d'/' -f1)
        echo "🌐 IP VPN: $VPN_IP"
    fi
    
    echo ""
    echo "Per disconnettere: ./disconnect_vpn.sh"
    echo "Per vedere i log: tail -f $VPN_LOG"
else
    echo "❌ ERRORE: Connessione VPN fallita!"
    echo "Controlla i log: tail -f $VPN_LOG"
    exit 1
fi 