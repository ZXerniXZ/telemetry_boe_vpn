#!/bin/bash

# Script di test per verificare il funzionamento dell'architettura
# Autore: Assistant
# Data: $(date)

set -e

# Colori per output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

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

# Funzione per testare endpoint
test_endpoint() {
    local url=$1
    local description=$2
    local expected_status=${3:-200}
    
    print_status "🔍 Test: $description"
    print_status "   URL: $url"
    
    if curl -s -o /dev/null -w "%{http_code}" "$url" | grep -q "$expected_status"; then
        print_success "✅ $description - OK ($expected_status)"
        return 0
    else
        print_error "❌ $description - FAILED"
        return 1
    fi
}

# Funzione per testare connessione VPN
test_vpn_connectivity() {
    print_status "🔍 Test connessione VPN..."
    
    # Verifica che il container VPN sia in esecuzione
    if docker ps | grep -q telemetry_vpn_client; then
        print_success "✅ Container VPN in esecuzione"
    else
        print_error "❌ Container VPN non in esecuzione"
        return 1
    fi
    
    # Test connessione ai dispositivi remoti (esempio)
    # Sostituisci con gli IP reali dei tuoi dispositivi
    local test_ips=("10.8.0.1" "10.8.0.2" "192.168.50.1")
    
    for ip in "${test_ips[@]}"; do
        if docker exec telemetry_backend ping -c 1 -W 2 "$ip" &> /dev/null; then
            print_success "✅ Connessione VPN a $ip - OK"
        else
            print_warning "⚠️  Connessione VPN a $ip - FAILED (potrebbe essere normale se il dispositivo non è online)"
        fi
    done
}

# Funzione per testare firewall
test_firewall() {
    print_status "🔍 Test configurazione firewall..."
    
    # Verifica porte aperte
    local required_ports=(80 443)
    
    for port in "${required_ports[@]}"; do
        if netstat -tlnp | grep -q ":$port "; then
            print_success "✅ Porta $port aperta"
        else
            print_error "❌ Porta $port non aperta"
        fi
    done
    
    # Verifica che la porta del backend non sia esposta pubblicamente
    if netstat -tlnp | grep -q ":8001 "; then
        print_warning "⚠️  Porta 8001 esposta pubblicamente (dovrebbe essere solo interna)"
    else
        print_success "✅ Porta 8001 correttamente non esposta"
    fi
}

# Funzione per testare certificati SSL
test_ssl() {
    print_status "🔍 Test certificati SSL..."
    
    local domain=${1:-"localhost"}
    
    if [ -f "deploy/certs/live/$domain/fullchain.pem" ]; then
        print_success "✅ Certificati SSL presenti"
        
        # Test validità certificato
        if openssl x509 -checkend 86400 -noout -in "deploy/certs/live/$domain/fullchain.pem" &> /dev/null; then
            print_success "✅ Certificato SSL valido"
        else
            print_warning "⚠️  Certificato SSL scaduto o in scadenza"
        fi
    else
        print_warning "⚠️  Certificati SSL non trovati (normale se non configurati)"
    fi
}

# Funzione per testare health check
test_health_checks() {
    print_status "🔍 Test health checks..."
    
    # Test health check Nginx
    if test_endpoint "http://localhost/health" "Health check Nginx" "200"; then
        print_success "✅ Health check Nginx OK"
    fi
    
    # Test health check backend (se disponibile)
    if test_endpoint "http://localhost/api/health" "Health check Backend" "200"; then
        print_success "✅ Health check Backend OK"
    else
        print_warning "⚠️  Health check Backend non disponibile"
    fi
}

# Funzione per testare funzionalità principali
test_main_functionality() {
    print_status "🔍 Test funzionalità principali..."
    
    # Test frontend
    if test_endpoint "http://localhost/" "Frontend accesso" "200"; then
        print_success "✅ Frontend accessibile"
    fi
    
    # Test API endpoints (se disponibili)
    local api_endpoints=("/api/scan" "/scan" "/auth/login")
    
    for endpoint in "${api_endpoints[@]}"; do
        if test_endpoint "http://localhost$endpoint" "API $endpoint" "200\|401\|404"; then
            print_success "✅ API $endpoint risponde"
        else
            print_warning "⚠️  API $endpoint non risponde"
        fi
    done
}

# Funzione per testare logs
test_logs() {
    print_status "🔍 Test logs..."
    
    # Verifica che i container abbiano logs
    local containers=("telemetry_backend" "telemetry_frontend" "telemetry_reverse_proxy" "telemetry_mqtt")
    
    for container in "${containers[@]}"; do
        if docker logs --tail 1 "$container" &> /dev/null; then
            print_success "✅ Logs $container disponibili"
        else
            print_warning "⚠️  Logs $container non disponibili"
        fi
    done
}

# Funzione principale
main() {
    print_status "🚀 Avvio test architettura Telemetry BOE"
    print_status "=========================================="
    
    local tests_passed=0
    local tests_total=0
    
    # Test 1: Verifica container in esecuzione
    print_status "\n📦 Test 1: Container in esecuzione"
    if docker-compose ps | grep -q "Up"; then
        print_success "✅ Tutti i container in esecuzione"
        ((tests_passed++))
    else
        print_error "❌ Alcuni container non in esecuzione"
    fi
    ((tests_total++))
    
    # Test 2: Health checks
    print_status "\n🏥 Test 2: Health checks"
    test_health_checks
    ((tests_total++))
    
    # Test 3: Firewall
    print_status "\n🛡️  Test 3: Configurazione firewall"
    test_firewall
    ((tests_total++))
    
    # Test 4: SSL
    print_status "\n🔐 Test 4: Certificati SSL"
    test_ssl
    ((tests_total++))
    
    # Test 5: Funzionalità principali
    print_status "\n⚙️  Test 5: Funzionalità principali"
    test_main_functionality
    ((tests_total++))
    
    # Test 6: VPN
    print_status "\n🔗 Test 6: Connessione VPN"
    test_vpn_connectivity
    ((tests_total++))
    
    # Test 7: Logs
    print_status "\n📋 Test 7: Logs"
    test_logs
    ((tests_total++))
    
    # Risultati finali
    print_status "\n📊 Risultati test"
    print_status "=================="
    print_status "Test completati: $tests_total"
    print_status "Test superati: $tests_passed"
    
    if [ $tests_passed -eq $tests_total ]; then
        print_success "🎉 Tutti i test superati!"
        exit 0
    else
        print_warning "⚠️  Alcuni test falliti. Controlla i logs per dettagli."
        exit 1
    fi
}

# Esegui test se script chiamato direttamente
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    main "$@"
fi 