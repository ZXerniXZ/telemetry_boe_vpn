#!/bin/bash

# Script per connettere alla VPN
# Uso: ./connect_vpn.sh

VPN_CONFIG="buoystage.ovpn"
VPN_DIR="/root/vpn"
LOG_FILE="/var/log/openvpn.log"

echo "=== VPN Connection Script ==="
echo "Config file: $VPN_CONFIG"
echo "Directory: $VPN_DIR"
echo "================================"

# Verifica che il file di configurazione esista
if [ ! -f "$VPN_DIR/$VPN_CONFIG" ]; then
    echo "❌ Errore: File $VPN_CONFIG non trovato in $VPN_DIR"
    exit 1
fi

# Verifica che OpenVPN sia installato
if ! command -v openvpn &> /dev/null; then
    echo "❌ Errore: OpenVPN non è installato"
    exit 1
fi

# Controlla se la VPN è già connessa
if ip link show tun0 &> /dev/null; then
    echo "⚠️  VPN già connessa (interfaccia tun0 attiva)"
    echo "IP VPN: $(ip addr show tun0 | grep 'inet ' | awk '{print $2}')"
    read -p "Vuoi disconnettere la VPN esistente? (y/N): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        echo "🔄 Disconnessione VPN esistente..."
        sudo killall openvpn 2>/dev/null
        sleep 2
    else
        echo "❌ Operazione annullata"
        exit 0
    fi
fi

# Crea il file di log se non esiste
sudo touch "$LOG_FILE"
sudo chmod 644 "$LOG_FILE"

echo "🔄 Connessione alla VPN..."
echo "📝 Log: $LOG_FILE"

# Avvia OpenVPN in background
cd "$VPN_DIR"
sudo openvpn \
    --config "$VPN_CONFIG" \
    --auth-nocache \
    --daemon \
    --log "$LOG_FILE" \
    --verb 3

# Attendi un momento per la connessione
sleep 3

# Verifica lo stato della connessione
if ip link show tun0 &> /dev/null; then
    VPN_IP=$(ip addr show tun0 | grep 'inet ' | awk '{print $2}')
    echo "✅ VPN connessa con successo!"
    echo "🌐 IP VPN: $VPN_IP"
    echo "📊 Routing attuale:"
    ip route show | grep -E "(default|tun0)" | head -3
else
    echo "❌ Errore: VPN non connessa"
    echo "📋 Ultimi log:"
    tail -10 "$LOG_FILE"
    exit 1
fi

echo ""
echo "🔗 Per disconnettere: sudo killall openvpn"
echo "📋 Per vedere i log: tail -f $LOG_FILE" 