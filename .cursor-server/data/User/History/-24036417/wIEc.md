# 🐳 Telemetry BOE - Setup Docker Completato

## 📁 File Creati

### Container Setup Completo
- `docker-compose.yml` - Orchestrazione di tutti i servizi in container
- `telemetry_boe_backend/Dockerfile` - Container backend Python FastAPI
- `telemetry_boe_frontend/Dockerfile` - Container frontend React/Vite
- `telemetry_boe_backend/.dockerignore` - Esclusioni per build backend
- `telemetry_boe_frontend/.dockerignore` - Esclusioni per build frontend

### Setup Ibrido (Fallback)
- `docker-compose.hybrid.yml` - Solo MQTT in container
- `start_hybrid_services.sh` - Script di avvio ibrido
- `stop_hybrid_services.sh` - Script di stop ibrido

### Script di Gestione
- `start_docker_services.sh` - Avvio completo containerizzato
- `stop_docker_services.sh` - Stop completo containerizzato

### Configurazione MQTT
- `mqtt/config/mosquitto.conf` - Configurazione Mosquitto
- `mqtt/data/` - Directory dati MQTT persistenti
- `mqtt/log/` - Directory log MQTT

### Documentazione
- `DOCKER_README.md` - Documentazione completa
- `DOCKER_SETUP_SUMMARY.md` - Questo file

## 🚀 Modi di Utilizzo

### Opzione 1: Setup Completo (Raccomandato)
```bash
# Avvia tutti i servizi in container
./start_docker_services.sh

# Ferma tutti i servizi
./stop_docker_services.sh
```

### Opzione 2: Setup Ibrido (Se problemi di rete)
```bash
# Avvia MQTT in container, Backend/Frontend locali
./start_hybrid_services.sh

# Ferma tutto (Ctrl+C o script separato)
./stop_hybrid_services.sh
```

### Opzione 3: Comandi Docker Manuali
```bash
# Setup completo
docker-compose up -d --build
docker-compose down

# Setup ibrido
docker-compose -f docker-compose.hybrid.yml up -d
docker-compose -f docker-compose.hybrid.yml down
```

## 🌐 Accesso ai Servizi

Dopo l'avvio, i servizi sono disponibili su:

- **Frontend**: http://localhost:5173
- **Backend API**: http://localhost:8001  
- **MQTT Broker**: localhost:1883
- **MQTT WebSocket**: localhost:9001

## ✨ Vantaggi del Nuovo Setup

### Setup Completo Docker
- ✅ Isolamento completo dei servizi
- ✅ Gestione automatica delle dipendenze
- ✅ Portabilità totale (funziona ovunque)
- ✅ Networking interno ottimizzato
- ✅ Hot reload per sviluppo
- ✅ Scalabilità futura

### Setup Ibrido
- ✅ Aggira problemi di rete durante build
- ✅ MQTT isolato in container per consistenza
- ✅ Debug più semplice per backend/frontend
- ✅ Setup veloce senza build
- ✅ Compatibilità con ambienti difficili

## 🔧 Troubleshooting

### Problema: Build fallisce per problemi di rete
**Soluzione**: Usa il setup ibrido
```bash
./start_hybrid_services.sh
```

### Problema: Porte già in uso
**Soluzione**: Ferma servizi esistenti
```bash
# Controlla cosa usa le porte
sudo netstat -tulpn | grep -E ':(1883|8001|5173|9001)'

# Ferma eventuali servizi Docker
docker stop $(docker ps -q)
```

### Problema: Container non si connette a MQTT
**Soluzione**: Verifica la rete Docker
```bash
docker network ls
docker network inspect root_telemetry-network
```

## 🔄 Migrazione dal Setup Precedente

1. **Ferma i servizi esistenti**:
   ```bash
   ./stop_services.sh
   ```

2. **Scegli il nuovo setup**:
   ```bash
   # Completo (raccomandato)
   ./start_docker_services.sh
   
   # Oppure ibrido (se problemi)
   ./start_hybrid_services.sh
   ```

3. **Verifica che tutto funzioni**:
   - Frontend: http://localhost:5173
   - Backend: http://localhost:8001/docs (API docs)
   - MQTT: Test con client MQTT su localhost:1883

## 📊 Confronto Setup

| Aspetto | Setup Originale | Setup Docker Completo | Setup Ibrido |
|---------|----------------|----------------------|--------------|
| **Isolamento** | ❌ Processi locali | ✅ Container separati | 🔶 MQTT isolato |
| **Portabilità** | ❌ Dipende da host | ✅ Funziona ovunque | 🔶 Dipende da Python/Node |
| **Setup** | 🔶 Manuale complesso | ✅ Un comando | ✅ Un comando |
| **Debug** | ✅ Accesso diretto | 🔶 Tramite container | ✅ Accesso diretto |
| **Scalabilità** | ❌ Limitata | ✅ Alta | 🔶 Media |
| **Problemi Rete** | ✅ Nessuno | ❌ Possibili durante build | ✅ Aggirati |

## 🎯 Raccomandazioni

1. **Prova prima il setup completo Docker** con `./start_docker_services.sh`
2. **Se ci sono problemi di rete**, usa il setup ibrido con `./start_hybrid_services.sh`
3. **Per sviluppo**, entrambi i setup supportano hot reload
4. **Per produzione**, usa sempre il setup completo Docker

## 📝 Note Tecniche

- Il setup usa Docker Compose v3.8
- DNS configurato su 8.8.8.8 per aggirare problemi systemd-resolved
- Volumi persistenti per dati MQTT
- Network bridge dedicato per comunicazione interna
- Mount bind per hot reload durante sviluppo 