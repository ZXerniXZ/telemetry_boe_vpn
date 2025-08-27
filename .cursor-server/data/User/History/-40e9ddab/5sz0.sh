#!/bin/bash

# Script per disconnettere la VPN
# Uso: ./disconnect_vpn.sh

echo "=== VPN Disconnection Script ==="
echo "================================"

# Controlla se la VPN è connessa
if ! ip link show tun0 &> /dev/null; then
    echo "ℹ️  VPN non è connessa (interfaccia tun0 non trovata)"
    exit 0
fi

# Mostra informazioni sulla connessione attuale
VPN_IP=$(ip addr show tun0 | grep 'inet ' | awk '{print $2}')
echo "🌐 IP VPN attuale: $VPN_IP"

# Chiedi conferma
read -p "Vuoi disconnettere la VPN? (y/N): " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "❌ Operazione annullata"
    exit 0
fi

echo "🔄 Disconnessione VPN..."

# Termina tutti i processi OpenVPN
sudo killall openvpn 2>/dev/null

# Attendi che l'interfaccia si chiuda
sleep 3

# Verifica che la VPN sia disconnessa
if ! ip link show tun0 &> /dev/null; then
    echo "✅ VPN disconnessa con successo!"
    echo "📊 Routing ripristinato:"
    ip route show | grep default | head -2
else
    echo "⚠️  VPN potrebbe essere ancora attiva"
    echo "📋 Processi OpenVPN attivi:"
    ps aux | grep openvpn | grep -v grep
fi

echo ""
echo "🔗 Per riconnettere: ./connect_vpn.sh" 