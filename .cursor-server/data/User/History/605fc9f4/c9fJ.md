# Telemetry BOE - Deploy Pubblico con Split Tunneling VPN

## 📋 Panoramica

Questo progetto implementa un sistema di telemetria per boe con accesso pubblico al frontend tramite HTTPS, mantenendo la connettività VPN per i dispositivi remoti.

### 🏗️ Architettura

```
Internet (HTTPS) → Nginx Reverse Proxy → Frontend React (Static)
                                    ↓
                              Backend API (FastAPI)
                                    ↓
                              MQTT Broker (Mosquitto)
                                    ↓
                              VPN Client (OpenVPN)
                                    ↓
                              Dispositivi Remoti (Boe)
```

### 🔐 Sicurezza

- **Frontend**: Accesso pubblico via HTTPS (porta 443)
- **Backend API**: Proxy tramite Nginx con rate limiting
- **MQTT**: Accesso solo tramite VPN (porte 1883, 9001)
- **VPN**: Split tunneling per isolare traffico remoto

## 🚀 Deploy Rapido

### Prerequisiti

- Ubuntu/Debian con Docker e Docker Compose
- Dominio configurato (vrbuoycs.sophyai.io)
- Accesso root o sudo

### 1. Setup Iniziale

```bash
# Clona il repository
git clone <repository-url>
cd telemetry-boe

# Rendi eseguibili gli script
chmod +x deploy/deploy.sh
chmod +x deploy/scripts/*.sh
chmod +x deploy/test.sh
```

### 2. Deploy Completo

```bash
# Esegui il deploy automatico
./deploy/deploy.sh
```

Il deploy include:
- ✅ Configurazione SSL con Let's Encrypt
- ✅ Setup firewall UFW
- ✅ Build frontend React
- ✅ Avvio servizi Docker
- ✅ Test funzionali
- ✅ Configurazione rinnovo automatico SSL

## 🔧 Configurazione Manuale

### SSL Certificate

```bash
# Setup manuale SSL
./deploy/scripts/setup-ssl.sh

# Verifica certificati
certbot certificates
```

### Firewall

```bash
# Setup manuale firewall
./deploy/scripts/setup-firewall.sh

# Verifica stato
ufw status verbose
```

### VPN Split Tunneling

Il file `vpn/buoystage-split.ovpn` è configurato per:
- **NON** reindirizzare tutto il traffico (no `redirect-gateway`)
- Route solo per subnet remote specifiche
- Mantenere default route su interfaccia pubblica

```bash
# Verifica routing
ip route show

# Test connettività VPN
docker exec telemetry_vpn_client ping 10.8.0.1
```

## 🧪 Test e Verifica

### Test Funzionali

```bash
# Esegui tutti i test
./deploy/test.sh

# Test specifici
curl -I https://vrbuoycs.sophyai.io
curl https://vrbuoycs.sophyai.io/api/health
```

### Checklist Verifica

- [ ] Frontend accessibile via HTTPS
- [ ] API backend risponde tramite proxy
- [ ] MQTT funziona solo via VPN
- [ ] SSL certificate valido
- [ ] Firewall attivo
- [ ] Container tutti in esecuzione

## 📊 Monitoraggio

### Log Servizi

```bash
# Log di tutti i servizi
docker-compose logs -f

# Log specifici
docker logs telemetry_nginx
docker logs telemetry_backend
docker logs telemetry_mqtt
docker logs telemetry_vpn_client
```

### Health Check

```bash
# Health check manuale
curl http://localhost/health
docker exec telemetry_backend curl -f http://localhost:8001/health
```

### Metriche

- **Nginx**: Access log in `/var/log/nginx/`
- **Backend**: Log Python con rotazione
- **MQTT**: Log Mosquitto
- **VPN**: Log OpenVPN

## 🔄 Manutenzione

### Aggiornamenti

```bash
# Pull ultime modifiche
git pull origin main

# Rebuild e restart
docker-compose down
docker-compose build --no-cache
docker-compose up -d
```

### Backup

```bash
# Backup configurazioni
tar -czf backup-$(date +%Y%m%d).tar.gz \
  deploy/ \
  vpn/ \
  docker-compose.yml \
  mqtt/config/ \
  mqtt/data/
```

### Rinnovo SSL

```bash
# Rinnovo manuale
certbot renew

# Restart Nginx dopo rinnovo
docker-compose restart reverse-proxy
```

## 🚨 Troubleshooting

### Problemi Comuni

#### 1. SSL Certificate Error

```bash
# Verifica certificati
ls -la deploy/certs/vrbuoycs.sophyai.io/

# Rigenera certificati
./deploy/scripts/setup-ssl.sh
```

#### 2. Container Non Avviano

```bash
# Verifica log
docker-compose logs

# Verifica risorse
docker system df
docker system prune
```

#### 3. VPN Non Connette

```bash
# Verifica configurazione
docker exec telemetry_vpn_client cat /vpn/config.ovpn

# Test connettività
docker exec telemetry_vpn_client ping 18.198.0.86
```

#### 4. API Non Risponde

```bash
# Verifica proxy Nginx
curl -I http://localhost/api/health

# Verifica backend diretto
docker exec telemetry_backend curl -f http://localhost:8001/health
```

### Debug Avanzato

```bash
# Shell nei container
docker exec -it telemetry_backend bash
docker exec -it telemetry_nginx sh
docker exec -it telemetry_vpn_client sh

# Verifica reti Docker
docker network ls
docker network inspect root_telemetry-network
```

## 📁 Struttura File

```
telemetry-boe/
├── deploy/
│   ├── deploy.sh              # Script deploy principale
│   ├── test.sh                # Test funzionali
│   ├── nginx/
│   │   └── app.conf           # Configurazione Nginx
│   ├── scripts/
│   │   ├── setup-ssl.sh       # Setup SSL
│   │   └── setup-firewall.sh  # Setup firewall
│   └── certs/                 # Certificati SSL
├── vpn/
│   ├── buoystage.ovpn         # Config VPN originale
│   └── buoystage-split.ovpn   # Config VPN split tunneling
├── docker-compose.yml         # Stack Docker
├── telemetry_boe_backend/     # Backend FastAPI
├── telemetry_boe_frontend/    # Frontend React
└── mqtt/                      # Configurazione MQTT
```

## 🔒 Sicurezza

### Best Practices Implementate

- ✅ HTTPS obbligatorio con HSTS
- ✅ Rate limiting su API
- ✅ Firewall con UFW
- ✅ Split tunneling VPN
- ✅ Isolamento reti Docker
- ✅ Health check automatici
- ✅ Log rotation
- ✅ Certificati SSL automatici

### Raccomandazioni Aggiuntive

- Configurare backup automatici
- Monitoraggio con Prometheus/Grafana
- Alerting per servizi down
- Audit log per accessi API
- WAF per protezione aggiuntiva

## 📞 Supporto

Per problemi o domande:
1. Controlla i log: `docker-compose logs`
2. Esegui test: `./deploy/test.sh`
3. Verifica configurazione
4. Contatta il team DevOps

---

**Nota**: Questo deploy è ottimizzato per ambiente di produzione con sicurezza by default. 