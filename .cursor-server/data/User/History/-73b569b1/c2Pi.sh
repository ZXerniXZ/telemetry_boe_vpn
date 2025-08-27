#!/bin/bash

# Script di test per verificare lo stato dei servizi Telemetry BOE
# Autore: Assistant
# Data: $(date)

# Colori per output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Funzione per stampare messaggi colorati
print_status() {
    echo -e "${BLUE}[TEST]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[✅ PASS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[⚠️  WARN]${NC} $1"
}

print_error() {
    echo -e "${RED}[❌ FAIL]${NC} $1"
}

# Contatori
TESTS_TOTAL=0
TESTS_PASSED=0

# Funzione per eseguire un test
run_test() {
    local test_name="$1"
    local test_command="$2"
    local expected_result="$3"
    
    TESTS_TOTAL=$((TESTS_TOTAL + 1))
    print_status "Testing: $test_name"
    
    if eval "$test_command" > /dev/null 2>&1; then
        if [ "$expected_result" = "pass" ]; then
            print_success "$test_name"
            TESTS_PASSED=$((TESTS_PASSED + 1))
        else
            print_error "$test_name (expected to fail but passed)"
        fi
    else
        if [ "$expected_result" = "fail" ]; then
            print_warning "$test_name (expected to fail)"
            TESTS_PASSED=$((TESTS_PASSED + 1))
        else
            print_error "$test_name"
        fi
    fi
}

echo -e "${BLUE}🧪 Test Suite - Telemetry BOE Services${NC}"
echo "=================================================="

# Test connettività porte
print_status "🔍 Verificando connettività servizi..."
echo

run_test "MQTT Broker (porta 1883)" "nc -z localhost 1883" "pass"
run_test "MQTT WebSocket (porta 9001)" "nc -z localhost 9001" "pass"
run_test "Backend API (porta 8001)" "nc -z localhost 8001" "pass"
run_test "Frontend (porta 5173)" "nc -z localhost 5173" "pass"

echo

# Test HTTP endpoints
print_status "🌐 Verificando endpoint HTTP..."
echo

run_test "Backend HTTP Response" "curl -s -f http://localhost:8001" "pass"
run_test "Backend API Docs" "curl -s -f http://localhost:8001/docs" "pass"
run_test "Frontend HTTP Response" "curl -s -f http://localhost:5173" "pass"

echo

# Test container Docker (se presente)
print_status "🐳 Verificando container Docker..."
echo

if docker ps > /dev/null 2>&1; then
    run_test "Docker daemon running" "docker ps" "pass"
    
    if docker ps | grep -q "telemetry_mqtt"; then
        run_test "MQTT container running" "docker ps | grep telemetry_mqtt" "pass"
    else
        print_warning "MQTT container non trovato (potrebbe essere setup locale)"
    fi
    
    if docker ps | grep -q "telemetry_backend"; then
        run_test "Backend container running" "docker ps | grep telemetry_backend" "pass"
    else
        print_warning "Backend container non trovato (potrebbe essere setup locale/ibrido)"
    fi
    
    if docker ps | grep -q "telemetry_frontend"; then
        run_test "Frontend container running" "docker ps | grep telemetry_frontend" "pass"
    else
        print_warning "Frontend container non trovato (potrebbe essere setup locale/ibrido)"
    fi
else
    print_warning "Docker non disponibile o non accessibile"
fi

echo

# Test processi locali
print_status "⚙️ Verificando processi locali..."
echo

if pgrep -f "uvicorn.*api_server" > /dev/null; then
    run_test "Backend locale (uvicorn) running" "pgrep -f 'uvicorn.*api_server'" "pass"
else
    print_warning "Backend locale non trovato (potrebbe essere in container)"
fi

if pgrep -f "vite" > /dev/null || pgrep -f "npm.*dev" > /dev/null; then
    run_test "Frontend locale (vite/npm) running" "pgrep -f 'vite|npm.*dev'" "pass"
else
    print_warning "Frontend locale non trovato (potrebbe essere in container)"
fi

echo

# Riepilogo
echo "=================================================="
echo -e "${BLUE}📊 Risultati Test Suite${NC}"
echo
echo -e "Test eseguiti: $TESTS_TOTAL"
echo -e "${GREEN}Test passati: $TESTS_PASSED${NC}"
echo -e "${RED}Test falliti: $((TESTS_TOTAL - TESTS_PASSED))${NC}"

if [ $TESTS_PASSED -eq $TESTS_TOTAL ]; then
    echo
    print_success "🎉 Tutti i test core sono passati!"
    echo
    echo -e "${GREEN}✅ I servizi Telemetry BOE sono operativi!${NC}"
    echo
    echo "Servizi accessibili:"
    echo "• Frontend: http://localhost:5173"
    echo "• Backend API: http://localhost:8001"
    echo "• API Docs: http://localhost:8001/docs"
    echo "• MQTT: localhost:1883"
    echo "• MQTT WebSocket: localhost:9001"
else
    echo
    print_warning "⚠️ Alcuni servizi potrebbero non essere attivi"
    echo
    echo "Verificare:"
    echo "• Che i servizi siano stati avviati correttamente"
    echo "• Che non ci siano conflitti di porta"
    echo "• I log per eventuali errori"
fi

echo 