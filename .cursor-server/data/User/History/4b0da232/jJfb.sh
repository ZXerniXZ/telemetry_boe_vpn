#!/bin/bash

# Script per risolvere l'accesso esterno al frontend/backend
# Autore: Sistema di Telemetria
# Data: $(date)

echo "=== Fix External Access ==="
echo "Risoluzione accesso esterno bypassando VPN per HTTP"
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

# Rimuovi le regole precedenti
echo "🗑️  Pulizia regole precedenti..."
./restore_routing.sh > /dev/null 2>&1

# Configurazione NAT per bypassare la VPN per il traffico HTTP
echo "🔧 Configurazione NAT per accesso HTTP..."

# Aggiungi regole iptables per bypassare la VPN per il traffico HTTP in entrata
sudo iptables -t nat -A PREROUTING -p tcp --dport $FRONTEND_PORT -j DNAT --to-destination $SERVER_IP:$FRONTEND_PORT
sudo iptables -t nat -A PREROUTING -p tcp --dport $BACKEND_PORT -j DNAT --to-destination $SERVER_IP:$BACKEND_PORT

# Aggiungi regole per il traffico di ritorno
sudo iptables -t nat -A POSTROUTING -p tcp --sport $FRONTEND_PORT -j SNAT --to-source $SERVER_IP
sudo iptables -t nat -A POSTROUTING -p tcp --sport $BACKEND_PORT -j SNAT --to-source $SERVER_IP

# Configura routing specifico per bypassare la VPN per il traffico locale
echo "🔧 Configurazione routing locale..."

# Crea una tabella di routing separata per il traffico locale
sudo ip route add default via 165.227.128.1 dev eth0 table 200

# Regola per il traffico locale (bypass VPN)
sudo ip rule add from $SERVER_IP table 200 priority 100

# Regola per il traffico in entrata verso le porte HTTP
sudo ip rule add iif eth0 dport $FRONTEND_PORT table 200 priority 150
sudo ip rule add iif eth0 dport $BACKEND_PORT table 200 priority 150

# Configura il firewall per permettere il traffico
echo "🔧 Configurazione firewall..."
sudo iptables -A INPUT -p tcp --dport $FRONTEND_PORT -j ACCEPT
sudo iptables -A INPUT -p tcp --dport $BACKEND_PORT -j ACCEPT
sudo iptables -A OUTPUT -p tcp --sport $FRONTEND_PORT -j ACCEPT
sudo iptables -A OUTPUT -p tcp --sport $BACKEND_PORT -j ACCEPT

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
echo "📋 Per ripristinare: ./restore_all.sh" 