#!/bin/bash

# Script per configurare l'accesso al frontend dall'esterno della VPN
# Autore: Sistema di Telemetria
# Data: $(date)

echo "=== Frontend Access Setup ==="
echo "Configurazione accesso frontend dall'esterno VPN"
echo ""

# IP del server
SERVER_IP="165.227.133.135"
FRONTEND_PORT="5173"
BACKEND_PORT="8001"

# Controlla se la VPN è connessa
if ! ip addr show tun0 > /dev/null 2>&1; then
    echo "❌ ERRORE: VPN non connessa!"
    echo "Connetti prima la VPN: ./connect_vpn.sh"
    exit 1
fi

echo "✅ VPN connessa rilevata"
echo "🌐 IP Server: $SERVER_IP"
echo "🎨 Frontend Port: $FRONTEND_PORT"
echo "🔧 Backend Port: $BACKEND_PORT"
echo ""

# Salva le regole di routing attuali
echo "📋 Salvataggio routing attuale..."
ip route show > /tmp/current_routes.txt

# Aggiungi regole di routing per bypassare la VPN per il traffico in entrata
echo "🔧 Configurazione routing per accesso esterno..."

# Regola per il traffico HTTP/HTTPS in entrata (porta 80, 443)
sudo ip route add 0.0.0.0/1 via 10.8.0.1 dev tun0 table 100
sudo ip route add 128.0.0.0/1 via 10.8.0.1 dev tun0 table 100

# Regola per mantenere il traffico locale e del frontend/backend
sudo ip route add 165.227.128.0/20 dev eth0 proto static table 100
sudo ip route add 10.19.0.0/16 dev eth0 proto kernel scope link src 10.19.0.9 table 100
sudo ip route add 10.114.0.0/20 dev eth1 proto kernel scope link src 10.114.0.3 table 100
sudo ip route add 172.17.0.0/16 dev docker0 proto kernel scope link src 172.17.0.1 table 100
sudo ip route add 172.18.0.0/16 dev br-61e55c25af7e proto kernel scope link src 172.18.0.1 table 100

# Regola per il server VPN
sudo ip route add 18.198.0.86 via 165.227.128.1 dev eth0 table 100

# Configura le regole di policy routing
echo "📋 Configurazione policy routing..."

# Regola per il traffico in uscita (mantiene VPN)
sudo ip rule add from 10.8.0.0/24 table 100 priority 100

# Regola per il traffico in entrata (bypass VPN)
sudo ip rule add to $SERVER_IP table main priority 200

# Regola per il traffico locale
sudo ip rule add from 165.227.133.135 table main priority 300

echo "✅ Configurazione completata!"
echo ""
echo "📊 Stato servizi:"
echo "   - Frontend: http://$SERVER_IP:$FRONTEND_PORT"
echo "   - Backend: http://$SERVER_IP:$BACKEND_PORT"
echo "   - VPN: Attiva (tun0)"
echo ""
echo "🌐 Test accesso:"
echo "   curl -I http://$SERVER_IP:$FRONTEND_PORT"
echo "   curl -I http://$SERVER_IP:$BACKEND_PORT"
echo ""
echo "📋 Per ripristinare routing originale: ./restore_routing.sh" 