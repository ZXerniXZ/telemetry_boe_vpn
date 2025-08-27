#!/bin/bash

# Script per ripristinare completamente tutte le configurazioni
# Autore: Sistema di Telemetria
# Data: $(date)

echo "=== Complete Restore ==="
echo "Ripristino completo di tutte le configurazioni"
echo ""

# IP del server
SERVER_IP="165.227.133.135"
FRONTEND_PORT="5173"
BACKEND_PORT="8001"

echo "🗑️  Rimozione regole iptables..."

# Rimuovi le regole iptables NAT
sudo iptables -t nat -D PREROUTING -p tcp --dport $FRONTEND_PORT -j DNAT --to-destination $SERVER_IP:$FRONTEND_PORT 2>/dev/null || true
sudo iptables -t nat -D PREROUTING -p tcp --dport $BACKEND_PORT -j DNAT --to-destination $SERVER_IP:$BACKEND_PORT 2>/dev/null || true
sudo iptables -t nat -D POSTROUTING -p tcp --sport $FRONTEND_PORT -j SNAT --to-source $SERVER_IP 2>/dev/null || true
sudo iptables -t nat -D POSTROUTING -p tcp --sport $BACKEND_PORT -j SNAT --to-source $SERVER_IP 2>/dev/null || true

# Rimuovi le regole firewall
sudo iptables -D INPUT -p tcp --dport $FRONTEND_PORT -j ACCEPT 2>/dev/null || true
sudo iptables -D INPUT -p tcp --dport $BACKEND_PORT -j ACCEPT 2>/dev/null || true
sudo iptables -D OUTPUT -p tcp --sport $FRONTEND_PORT -j ACCEPT 2>/dev/null || true
sudo iptables -D OUTPUT -p tcp --sport $BACKEND_PORT -j ACCEPT 2>/dev/null || true

echo "🗑️  Rimozione regole routing..."

# Rimuovi le regole di policy routing
sudo ip rule del from $SERVER_IP table 200 priority 100 2>/dev/null || true
sudo ip rule del iif eth0 dport $FRONTEND_PORT table 200 priority 150 2>/dev/null || true
sudo ip rule del iif eth0 dport $BACKEND_PORT table 200 priority 150 2>/dev/null || true

# Rimuovi la tabella di routing personalizzata
sudo ip route flush table 200 2>/dev/null || true

# Ripristina anche le regole precedenti
./restore_routing.sh > /dev/null 2>&1

echo "✅ Ripristino completato!"
echo ""
echo "📊 Routing attuale:"
ip route show | head -5
echo ""
echo "🌐 Regole policy routing:"
ip rule show
echo ""
echo "📋 Per riconfigurare: ./fix_external_access.sh" 