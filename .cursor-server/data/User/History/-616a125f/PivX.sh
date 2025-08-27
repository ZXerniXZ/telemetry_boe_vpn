#!/bin/bash

# Script per connettere alla VPN
# Uso: ./connect_vpn.sh

VPN_CONFIG="buoystage.ovpn"
VPN_LOG="/var/log/openvpn.log"
PID_FILE="/var/run/openvpn.pid"

echo "=== VPN Connection Script ==="
echo "Config file: $VPN_CONFIG"
echo "Log file: $VPN_LOG"
echo ""

# Controlla se il file di configurazione esiste
if [ ! -f "$VPN_CONFIG" ]; then
    echo "❌ Errore: File $VPN_CONFIG non trovato!"
    echo "Assicurati di essere nella directory corretta (/root/vpn)"
    exit 1
fi

# Controlla se OpenVPN è già in esecuzione
if pgrep -x "openvpn" > /dev/null; then
    echo "⚠️  OpenVPN è già in esecuzione!"
    echo "Vuoi fermare la connessione esistente? (y/n)"
    read -r response
    if [[ "$response" =~ ^[Yy]$ ]]; then
        echo "Fermando OpenVPN..."
        sudo killall openvpn
        sleep 2
    else
        echo "Operazione annullata."
        exit 0
    fi
fi

# Crea il file di log se non esiste
sudo touch "$VPN_LOG"
sudo chmod 644 "$VPN_LOG"

echo "🔌 Connessione alla VPN..."
echo "Server: 18.198.0.86:1194"
echo ""

# Avvia OpenVPN in background
sudo openvpn \
    --config "$VPN_CONFIG" \
    --auth-nocache \
    --daemon \
    --log "$VPN_LOG" \
    --writepid "$PID_FILE"

# Aspetta un momento per la connessione
sleep 3

# Controlla se la connessione è riuscita
if pgrep -x "openvpn" > /dev/null; then
    echo "✅ VPN connessa con successo!"
    echo ""
    echo "📊 Informazioni di rete:"
    echo "IP VPN: $(ip addr show tun0 2>/dev/null | grep 'inet ' | awk '{print $2}' | cut -d'/' -f1)"
    echo "Gateway VPN: $(ip route show | grep '0.0.0.0/1' | awk '{print $3}')"
    echo ""
    echo "📝 Log file: $VPN_LOG"
    echo "PID file: $PID_FILE"
    echo ""
    echo "Per disconnettere: sudo killall openvpn"
else
    echo "❌ Errore nella connessione VPN!"
    echo "Controlla i log: tail -f $VPN_LOG"
    exit 1
fi 