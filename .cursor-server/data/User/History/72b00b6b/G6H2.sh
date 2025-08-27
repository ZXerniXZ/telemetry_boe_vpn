#!/bin/bash

# Script per ripristinare il routing originale
# Autore: Sistema di Telemetria
# Data: $(date)

echo "=== Routing Restore ==="
echo "Ripristino routing originale"
echo ""

# Rimuovi le regole di policy routing aggiunte
echo "🗑️  Rimozione regole policy routing..."

# Rimuovi le regole di policy routing (se esistono)
sudo ip rule del from 10.8.0.0/24 table 100 priority 100 2>/dev/null || true
sudo ip rule del to 165.227.133.135 table main priority 200 2>/dev/null || true
sudo ip rule del from 165.227.133.135 table main priority 300 2>/dev/null || true

# Rimuovi la tabella di routing personalizzata
echo "🗑️  Rimozione tabella routing personalizzata..."
sudo ip route flush table 100 2>/dev/null || true

echo "✅ Routing ripristinato!"
echo ""
echo "📊 Routing attuale:"
ip route show | head -10
echo ""
echo "🌐 Regole policy routing:"
ip rule show
echo ""
echo "📋 Per riconfigurare accesso frontend: ./setup_frontend_access.sh" 