# Telemetry BOE - Deployment con Accesso Pubblico e VPN Split Tunneling

## 📋 Panoramica

Questo progetto implementa un'architettura che consente:
- **Accesso pubblico al frontend** tramite HTTPS
- **Connettività VPN ai dispositivi remoti** per il backend
- **Split tunneling** per evitare che tutto il traffico passi attraverso la VPN
- **Sicurezza by default** con firewall, rate limiting e certificati SSL

## 🏗️ Architettura

```
┌─────────────────┐    HTTPS     ┌─────────────────┐
│   Client Web    │ ────────────► │  Nginx Reverse  │
│   (Pubblico)    │              │     Proxy       │
└─────────────────┘              └─────────────────┘
                                          │
                                          ▼
┌─────────────────┐              ┌─────────────────┐
│   Frontend      │ ◄──────────── │   Backend       │
│   (React)       │              │   (FastAPI)     │
└─────────────────┘              └─────────────────┘
                                          │
                                          ▼
┌─────────────────┐              ┌─────────────────┐
│   MQTT Broker   │ ◄──────────── │   VPN Client    │
│   (Mosquitto)   │              │   (OpenVPN)     │
└─────────────────┘              └─────────────────┘
                                          │
                                          ▼
                                 ┌─────────────────┐
                                 │  Dispositivi    │
                                 │    Remoti       │
                                 │   (Via VPN)     │
                                 └─────────────────┘
```

## 🚀 Setup Rapido

### 1. Prerequisiti

```bash
# Verifica Docker e Docker Compose
docker --version
docker-compose --version

# Verifica UFW (firewall)
ufw --version
```

### 2. Configurazione Firewall

```bash
# Configura firewall (interattivo)
./deploy/scripts/setup-firewall.sh
```

### 3. Configurazione SSL (Opzionale)

```bash
# Se hai un dominio
./deploy/scripts/setup-ssl.sh your-domain.com admin@example.com

# Per sviluppo locale (senza SSL)
# Salta questo passaggio
```

### 4. Avvio Servizi

```bash
# Build e avvio
docker-compose up -d --build

# Verifica stato
docker-compose ps
```

### 5. Test Funzionalità

```bash
# Esegui test completi
./deploy/test.sh
```

## 📁 Struttura Progetto

```
telemetry-boe/
├── docker-compose.yml              # Configurazione servizi
├── deploy/
│   ├── nginx/
│   │   ├── app.conf               # Configurazione Nginx
│   │   └── logs/                  # Log Nginx
│   ├── certs/                     # Certificati SSL
│   └── scripts/
│       ├── setup-ssl.sh           # Setup certificati
│       ├── setup-firewall.sh      # Setup firewall
│       └── renew-ssl.sh           # Rinnovo automatico SSL
├── vpn/
│   ├── buoystage.ovpn             # Config VPN originale
│   └── buoystage-split.ovpn       # Config VPN split tunneling
├── telemetry_boe_backend/         # Backend FastAPI
├── telemetry_boe_frontend/        # Frontend React
└── mqtt/                          # Configurazione MQTT
```

## 🔧 Configurazione Dettagliata

### Docker Compose

Il `docker-compose.yml` include:

- **Frontend**: Build statico servito da Nginx
- **Backend**: FastAPI accessibile solo internamente
- **MQTT**: Broker per comunicazione real-time
- **Reverse Proxy**: Nginx con HTTPS e routing
- **VPN Client**: Container OpenVPN per dispositivi remoti

### Reti Docker

- `telemetry-network`: Rete principale per comunicazione interna
- `vpn-network`: Rete isolata per accesso VPN

### Porte Esposte

- **80**: HTTP (redirect a HTTPS)
- **443**: HTTPS (frontend + API)
- **1883**: MQTT (opzionale, solo se necessario)
- **9001**: MQTT WebSocket (opzionale)

### Split Tunneling VPN

La configurazione `buoystage-split.ovpn` include:

```bash
# NON reindirizzare tutto il traffico
# redirect-gateway def1  # COMMENTATO

# Route solo per subnet specifiche
route 10.8.0.0 255.255.0.0
route 192.168.50.0 255.255.255.0
```

## 🔐 Sicurezza

### Firewall (UFW)

- **Default**: Deny incoming, Allow outgoing
- **Porte aperte**: 22 (SSH), 80 (HTTP), 443 (HTTPS)
- **Rate limiting**: Applicato a SSH, HTTP, HTTPS
- **MQTT**: Non esposto pubblicamente (raccomandato)

### SSL/TLS

- **Certificati**: Let's Encrypt automatici
- **Rinnovo**: Automatico via cron job
- **Headers**: HSTS, X-Frame-Options, X-Content-Type-Options

### Rate Limiting

- **API**: 10 richieste/secondo per IP
- **Burst**: 20 richieste per picchi temporanei

## 📊 Monitoraggio

### Health Checks

```bash
# Health check Nginx
curl http://localhost/health

# Health check Backend
curl http://localhost/api/health
```

### Logs

```bash
# Log Nginx
tail -f deploy/nginx/logs/access.log
tail -f deploy/nginx/logs/error.log

# Log container
docker-compose logs -f [service_name]

# Log firewall
tail -f /var/log/ufw.log
```

### Test Completi

```bash
# Esegui tutti i test
./deploy/test.sh
```

## 🔄 Manutenzione

### Aggiornamenti

```bash
# Pull ultime immagini
docker-compose pull

# Rebuild e restart
docker-compose up -d --build

# Zero downtime (opzionale)
docker-compose up -d --build --no-deps --scale backend=2
```

### Backup

```bash
# Backup configurazioni
tar -czf backup-$(date +%Y%m%d).tar.gz \
    deploy/nginx/app.conf \
    deploy/certs/ \
    vpn/ \
    docker-compose.yml

# Backup dati MQTT
docker run --rm -v telemetry-boe_mqtt_data:/data -v $(pwd):/backup alpine tar czf /backup/mqtt-data-$(date +%Y%m%d).tar.gz -C /data .
```

### Troubleshooting

#### Problemi Comuni

1. **Porta 8001 esposta pubblicamente**
   ```bash
   # Verifica configurazione
   netstat -tlnp | grep :8001
   # Dovrebbe essere vuoto
   ```

2. **VPN non funziona**
   ```bash
   # Verifica container VPN
   docker logs telemetry_vpn_client
   
   # Test connessione
   docker exec telemetry_backend ping 10.8.0.1
   ```

3. **Certificati SSL scaduti**
   ```bash
   # Rinnovo manuale
   ./deploy/scripts/renew-ssl.sh
   ```

4. **Frontend non accessibile**
   ```bash
   # Verifica build
   docker exec telemetry_frontend ls -la /app/dist/
   
   # Verifica Nginx
   docker logs telemetry_reverse_proxy
   ```

## 🚨 Rollback

### Rollback Rapido

```bash
# Ferma servizi
docker-compose down

# Ripristina configurazione precedente
git checkout main
docker-compose up -d
```

### Rollback Completo

```bash
# Rimuovi tutto
docker-compose down -v
docker system prune -f

# Ripristina backup
tar -xzf backup-YYYYMMDD.tar.gz
docker-compose up -d
```

## 📞 Supporto

### Comandi Utili

```bash
# Stato servizi
docker-compose ps

# Log in tempo reale
docker-compose logs -f

# Shell in container
docker exec -it telemetry_backend bash

# Verifica reti
docker network ls
docker network inspect telemetry-boe_telemetry-network
```

### Variabili d'Ambiente

```bash
# Backend
HOST=0.0.0.0
PORT=8001
MQTT_HOST=mqtt
MQTT_PORT=1883

# Frontend
NODE_ENV=production

# VPN
VPN_CONFIG=/vpn/config.ovpn
VPN_AUTH=none
```

## 📝 Note di Sicurezza

1. **SSH**: Mantieni sempre abilitato per accesso di emergenza
2. **MQTT**: Non esporre pubblicamente senza autenticazione
3. **Docker**: Non esporre daemon senza TLS
4. **Certificati**: Rinnovo automatico configurato
5. **Firewall**: Rate limiting attivo su tutte le porte pubbliche

## 🔄 Aggiornamenti Automatici

Il sistema include:

- **SSL**: Rinnovo automatico via cron
- **Logs**: Rotazione automatica
- **Health checks**: Monitoraggio continuo
- **Backup**: Script per backup automatici (da configurare)

---

**⚠️ IMPORTANTE**: Testa sempre in ambiente di sviluppo prima del deployment in produzione! 