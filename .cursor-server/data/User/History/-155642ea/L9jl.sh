#!/bin/bash

echo "=== Test Accesso Esterno ==="
echo "IP Pubblico: 18.198.0.86"
echo ""

echo "1. Test Frontend (porta 5173):"
if curl -s -m 5 http://18.198.0.86:5173 > /dev/null; then
    echo "✅ Frontend accessibile dall'esterno"
else
    echo "❌ Frontend non accessibile dall'esterno"
fi

echo ""
echo "2. Test Backend (porta 8001):"
if curl -s -m 5 http://18.198.0.86:8001/scan > /dev/null; then
    echo "✅ Backend accessibile dall'esterno"
else
    echo "❌ Backend non accessibile dall'esterno"
fi

echo ""
echo "3. Test MQTT WebSocket (porta 9001):"
if nc -z -w 5 18.198.0.86 9001 2>/dev/null; then
    echo "✅ MQTT WebSocket accessibile dall'esterno"
else
    echo "❌ MQTT WebSocket non accessibile dall'esterno"
fi

echo ""
echo "4. Test MQTT (porta 1883):"
if nc -z -w 5 18.198.0.86 1883 2>/dev/null; then
    echo "✅ MQTT accessibile dall'esterno"
else
    echo "❌ MQTT non accessibile dall'esterno"
fi

echo ""
echo "=== URL di Accesso ==="
echo "🌐 Frontend: http://18.198.0.86:5173"
echo "🔧 Backend API: http://18.198.0.86:8001"
echo "📡 MQTT WebSocket: ws://18.198.0.86:9001"
echo "📡 MQTT: 18.198.0.86:1883" 