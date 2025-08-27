#!/bin/bash

# Health Check Script per Sistema IoT
# ===================================

set -e

# Colori per output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configurazione
FRONTEND_URL="https://vrbuoycs.sophyai.io"
API_URL="https://vrbuoycs.sophyai.io/api"
MQTT_BROKER="localhost"
MQTT_PORT="1883"
MQTT_WS_PORT="9001"

# Funzione per log con timestamp
log() {
    echo -e "[$(date '+%Y-%m-%d %H:%M:%S')] $1"
}

# Funzione per test HTTP
test_http() {
    local url=$1
    local name=$2
    local timeout=${3:-10}
    
    log "${BLUE}Testing $name...${NC}"
    
    if curl -s -f --max-time $timeout "$url" > /dev/null 2>&1; then
        log "${GREEN}✓ $name is UP${NC}"
        return 0
    else
        log "${RED}✗ $name is DOWN${NC}"
        return 1
    fi
}

# Funzione per test MQTT
test_mqtt() {
    log "${BLUE}Testing MQTT Broker...${NC}"
    
    # Test connessione TCP
    if timeout 5 bash -c "</dev/tcp/$MQTT_BROKER/$MQTT_PORT" 2>/dev/null; then
        log "${GREEN}✓ MQTT TCP ($MQTT_PORT) is UP${NC}"
    else
        log "${RED}✗ MQTT TCP ($MQTT_PORT) is DOWN${NC}"
        return 1
    fi
    
    # Test WebSocket
    if timeout 5 bash -c "</dev/tcp/$MQTT_BROKER/$MQTT_WS_PORT" 2>/dev/null; then
        log "${GREEN}✓ MQTT WebSocket ($MQTT_WS_PORT) is UP${NC}"
    else
        log "${RED}✗ MQTT WebSocket ($MQTT_WS_PORT) is DOWN${NC}"
        return 1
    fi
    
    return 0
}

# Funzione per test Docker containers
test_docker() {
    log "${BLUE}Testing Docker containers...${NC}"
    
    local all_up=true
    
    # Lista dei container attesi
    local containers=("telemetry_boe_frontend" "telemetry_boe_backend" "mqtt" "nginx")
    
    for container in "${containers[@]}"; do
        if docker ps --format "table {{.Names}}" | grep -q "^$container$"; then
            local status=$(docker ps --format "table {{.Status}}" --filter "name=$container")
            log "${GREEN}✓ Container $container is running: $status${NC}"
        else
            log "${RED}✗ Container $container is not running${NC}"
            all_up=false
        fi
    done
    
    if [ "$all_up" = true ]; then
        return 0
    else
        return 1
    fi
}

# Funzione per test VPN
test_vpn() {
    log "${BLUE}Testing VPN connection...${NC}"
    
    # Controlla se il tunnel VPN è attivo
    if ip route show | grep -q "192.168.100.0/24"; then
        log "${GREEN}✓ VPN tunnel is active${NC}"
        
        # Test connettività ai dispositivi remoti
        local remote_devices=("192.168.100.10" "192.168.100.20" "192.168.100.30")
        local reachable_count=0
        
        for device in "${remote_devices[@]}"; do
            if ping -c 1 -W 2 "$device" > /dev/null 2>&1; then
                log "${GREEN}  ✓ Device $device is reachable${NC}"
                ((reachable_count++))
            else
                log "${YELLOW}  ⚠ Device $device is not reachable${NC}"
            fi
        done
        
        log "${BLUE}  Devices reachable: $reachable_count/${#remote_devices[@]}${NC}"
        return 0
    else
        log "${RED}✗ VPN tunnel is not active${NC}"
        return 1
    fi
}

# Funzione per test SSL/TLS
test_ssl() {
    log "${BLUE}Testing SSL/TLS certificates...${NC}"
    
    local domain="vrbuoycs.sophyai.io"
    
    # Test certificato SSL
    if echo | openssl s_client -servername "$domain" -connect "$domain:443" 2>/dev/null | openssl x509 -noout -dates > /dev/null 2>&1; then
        local expiry=$(echo | openssl s_client -servername "$domain" -connect "$domain:443" 2>/dev/null | openssl x509 -noout -enddate | cut -d= -f2)
        log "${GREEN}✓ SSL certificate is valid until: $expiry${NC}"
        return 0
    else
        log "${RED}✗ SSL certificate is invalid or expired${NC}"
        return 1
    fi
}

# Funzione per test firewall
test_firewall() {
    log "${BLUE}Testing firewall status...${NC}"
    
    if ufw status | grep -q "Status: active"; then
        log "${GREEN}✓ UFW firewall is active${NC}"
        
        # Controlla porte aperte
        local open_ports=$(ufw status | grep "ALLOW" | wc -l)
        log "${BLUE}  Open ports: $open_ports${NC}"
        
        return 0
    else
        log "${RED}✗ UFW firewall is not active${NC}"
        return 1
    fi
}

# Funzione per test risorse sistema
test_system() {
    log "${BLUE}Testing system resources...${NC}"
    
    # CPU usage
    local cpu_usage=$(top -bn1 | grep "Cpu(s)" | awk '{print $2}' | cut -d'%' -f1)
    log "${BLUE}  CPU Usage: ${cpu_usage}%${NC}"
    
    # Memory usage
    local mem_usage=$(free | grep Mem | awk '{printf "%.1f", $3/$2 * 100.0}')
    log "${BLUE}  Memory Usage: ${mem_usage}%${NC}"
    
    # Disk usage
    local disk_usage=$(df / | tail -1 | awk '{print $5}' | sed 's/%//')
    log "${BLUE}  Disk Usage: ${disk_usage}%${NC}"
    
    # Controlla soglie
    if (( $(echo "$cpu_usage > 80" | bc -l) )); then
        log "${YELLOW}  ⚠ High CPU usage${NC}"
    fi
    
    if (( $(echo "$mem_usage > 80" | bc -l) )); then
        log "${YELLOW}  ⚠ High memory usage${NC}"
    fi
    
    if [ "$disk_usage" -gt 80 ]; then
        log "${YELLOW}  ⚠ High disk usage${NC}"
    fi
    
    return 0
}

# Funzione per test API endpoints
test_api() {
    log "${BLUE}Testing API endpoints...${NC}"
    
    local endpoints=(
        "/docs"
        "/health"
        "/api/boats"
        "/api/telemetry"
    )
    
    local all_ok=true
    
    for endpoint in "${endpoints[@]}"; do
        if curl -s -f --max-time 5 "$API_URL$endpoint" > /dev/null 2>&1; then
            log "${GREEN}  ✓ $endpoint is responding${NC}"
        else
            log "${RED}  ✗ $endpoint is not responding${NC}"
            all_ok=false
        fi
    done
    
    if [ "$all_ok" = true ]; then
        return 0
    else
        return 1
    fi
}

# Funzione principale
main() {
    log "${BLUE}=== IoT System Health Check ===${NC}"
    log "Starting comprehensive health check..."
    
    local overall_status=0
    
    # Test servizi web
    log "\n${BLUE}--- Web Services ---${NC}"
    test_http "$FRONTEND_URL" "Frontend" || overall_status=1
    test_http "$API_URL/docs" "API Documentation" || overall_status=1
    
    # Test API endpoints
    log "\n${BLUE}--- API Endpoints ---${NC}"
    test_api || overall_status=1
    
    # Test MQTT
    log "\n${BLUE}--- MQTT Services ---${NC}"
    test_mqtt || overall_status=1
    
    # Test Docker containers
    log "\n${BLUE}--- Docker Containers ---${NC}"
    test_docker || overall_status=1
    
    # Test VPN
    log "\n${BLUE}--- VPN Connection ---${NC}"
    test_vpn || overall_status=1
    
    # Test SSL/TLS
    log "\n${BLUE}--- SSL/TLS Security ---${NC}"
    test_ssl || overall_status=1
    
    # Test Firewall
    log "\n${BLUE}--- Firewall Status ---${NC}"
    test_firewall || overall_status=1
    
    # Test risorse sistema
    log "\n${BLUE}--- System Resources ---${NC}"
    test_system
    
    # Risultato finale
    log "\n${BLUE}=== Health Check Summary ===${NC}"
    if [ $overall_status -eq 0 ]; then
        log "${GREEN}✓ All critical services are operational${NC}"
        exit 0
    else
        log "${RED}✗ Some services are experiencing issues${NC}"
        exit 1
    fi
}

# Esegui health check
main "$@" 