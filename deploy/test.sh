#!/bin/bash

# Script di test per verificare il funzionamento dei servizi
# Autore: DevOps/SRE
# Data: $(date)

set -e

# Colori per output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Funzione per stampare messaggi colorati
print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Configurazione
DOMAIN="vrbuoycs.sophyai.io"
API_BASE="https://$DOMAIN/api"

print_status "🧪 Test funzionali per Telemetry BOE"

# Funzione per testare endpoint
test_endpoint() {
    local url=$1
    local description=$2
    local expected_status=${3:-200}
    
    print_status "🔍 Test: $description"
    print_status "   URL: $url"
    
    if curl -s -o /dev/null -w "%{http_code}" "$url" | grep -q "$expected_status"; then
        print_success "   ✅ Status: $expected_status"
        return 0
    else
        local actual_status=$(curl -s -o /dev/null -w "%{http_code}" "$url")
        print_error "   ❌ Status: $actual_status (expected: $expected_status)"
        return 1
    fi
}

# Test 1: Verifica che i container siano in esecuzione
print_status "🐳 Test 1: Verifica container Docker"
container_status=0
for container in telemetry_mqtt telemetry_backend telemetry_nginx telemetry_vpn_client; do
    if docker ps | grep -q "$container"; then
        print_success "   ✅ $container: RUNNING"
    else
        print_error "   ❌ $container: NOT RUNNING"
        container_status=1
    fi
done

if [ $container_status -eq 0 ]; then
    print_success "   ✅ Tutti i container sono in esecuzione"
else
    print_error "   ❌ Alcuni container non sono in esecuzione"
fi

# Test 2: Verifica health check
print_status "🏥 Test 2: Health check servizi"
if curl -s http://localhost/health | grep -q "healthy"; then
    print_success "   ✅ Nginx health check: OK"
else
    print_error "   ❌ Nginx health check: FAILED"
fi

# Test 3: Verifica redirect HTTP → HTTPS
print_status "🔄 Test 3: Redirect HTTP → HTTPS"
if curl -s -I "http://$DOMAIN" | grep -q "301"; then
    print_success "   ✅ Redirect HTTP → HTTPS: OK"
else
    print_error "   ❌ Redirect HTTP → HTTPS: FAILED"
fi

# Test 4: Verifica HTTPS
print_status "🔒 Test 4: HTTPS e certificati"
if curl -s -I "https://$DOMAIN" | grep -q "200"; then
    print_success "   ✅ HTTPS: OK"
else
    print_error "   ❌ HTTPS: FAILED"
fi

# Test 5: Verifica frontend
print_status "📱 Test 5: Frontend React"
if curl -s "https://$DOMAIN" | grep -q "index.html\|React\|telemetry"; then
    print_success "   ✅ Frontend: OK"
else
    print_error "   ❌ Frontend: FAILED"
fi

# Test 6: Verifica API backend
print_status "🔧 Test 6: Backend API"
test_endpoint "$API_BASE/health" "API Health Check" 200
test_endpoint "$API_BASE/scan" "API Scan Endpoint" 200

# Test 7: Verifica MQTT
print_status "📡 Test 7: MQTT Broker"
if docker exec telemetry_mqtt mosquitto_pub -h localhost -t test -m ping 2>/dev/null; then
    print_success "   ✅ MQTT Broker: OK"
else
    print_error "   ❌ MQTT Broker: FAILED"
fi

# Test 8: Verifica VPN
print_status "🔐 Test 8: VPN Client"
if docker exec telemetry_vpn_client ping -c 1 10.8.0.1 2>/dev/null; then
    print_success "   ✅ VPN Client: OK"
else
    print_warning "   ⚠️ VPN Client: NOT CONNECTED (normale se non configurato)"
fi

# Test 9: Verifica firewall
print_status "🔥 Test 9: Firewall UFW"
if ufw status | grep -q "Status: active"; then
    print_success "   ✅ UFW: ACTIVE"
    ufw status | grep -E "(80|443|22)" || print_warning "   ⚠️ Porte principali non visibili"
else
    print_warning "   ⚠️ UFW: INACTIVE"
fi

# Test 10: Verifica SSL certificate
print_status "🔐 Test 10: SSL Certificate"
if openssl s_client -connect "$DOMAIN:443" -servername "$DOMAIN" < /dev/null 2>/dev/null | grep -q "Verify return code: 0"; then
    print_success "   ✅ SSL Certificate: VALID"
else
    print_error "   ❌ SSL Certificate: INVALID"
fi

# Riepilogo
print_status "📊 Riepilogo test:"
print_status "   • Container Docker: $(docker ps --format 'table {{.Names}}\t{{.Status}}' | grep telemetry | wc -l) attivi"
print_status "   • Frontend: https://$DOMAIN"
print_status "   • API: $API_BASE"
print_status "   • MQTT: localhost:1883 (solo VPN)"
print_status "   • WebSocket: localhost:9001 (solo VPN)"

print_success "🎉 Test completati!"
print_status "📋 Per debug:"
print_status "   • Log container: docker-compose logs"
print_status "   • Log Nginx: docker logs telemetry_nginx"
print_status "   • Log Backend: docker logs telemetry_backend"
print_status "   • Log MQTT: docker logs telemetry_mqtt" 