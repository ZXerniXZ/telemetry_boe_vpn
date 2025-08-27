#!/bin/bash

# Script per connettersi alla VPN
# Uso: ./connect_vpn.sh

VPN_CONFIG="buoystage.ovpn"
VPN_DIR="/root/vpn"
LOG_FILE="/var/log/openvpn.log"

echo "=== VPN Connection Script ==="
echo "Configurazione: $VPN_CONFIG"
echo "Directory: $VPN_DIR"
echo ""

# Verifica che il file di configurazione esista
if [ ! -f "$VPN_DIR/$VPN_CONFIG" ]; then
    echo "❌ Errore: File $VPN_CONFIG non trovato in $VPN_DIR"
    exit 1
fi

# Verifica che OpenVPN sia installato
if ! command -v openvpn &> /dev/null; then
    echo "❌ Errore: OpenVPN non è installato"
    echo "Installa con: apt install openvpn"
    exit 1
fi

# Verifica se la VPN è già connessa
if ip link show tun0 &> /dev/null; then
    echo "⚠️  VPN già connessa (interfaccia tun0 attiva)"
    echo "IP VPN: $(ip addr show tun0 | grep 'inet ' | awk '{print $2}')"
    echo ""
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
echo "Log file: $LOG_FILE"
echo ""

# Avvia OpenVPN in background
cd "$VPN_DIR"
sudo openvpn \
    --config "$VPN_CONFIG" \
    --auth-nocache \
    --daemon \
    --log "$LOG_FILE" \
    --verb 3

# Attendi un momento per la connessione
echo "⏳ Attendo la connessione..."
sleep 5

# Verifica lo stato della connessione
if ip link show tun0 &> /dev/null; then
    VPN_IP=$(ip addr show tun0 | grep 'inet ' | awk '{print $2}')
    echo "✅ VPN connessa con successo!"
    echo "📡 Interfaccia: tun0"
    echo "🌐 IP VPN: $VPN_IP"
    echo "📊 Routing:"
    ip route show | grep -E "(default|0\.0\.0\.0)" | head -2
    echo ""
    echo "📋 Per disconnettere: sudo killall openvpn"
    echo "📋 Per vedere i log: tail -f $LOG_FILE"
else
    echo "❌ Errore: VPN non connessa"
    echo "📋 Controlla i log: tail -f $LOG_FILE"
    exit 1
fi 