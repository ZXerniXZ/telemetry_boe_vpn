# Telemetry BOE - Setup Docker

Questo progetto utilizza Docker Compose per orchestrare tutti i servizi in container separati.

## Struttura dei Servizi

Il progetto è composto da 3 servizi principali:

### 1. 🔌 MQTT Server (Mosquitto)
- **Container**: `telemetry_mqtt`
- **Porta MQTT**: `1883`
- **Porta WebSocket**: `9001`
- **Configurazione**: `./mqtt/config/mosquitto.conf`

### 2. 🐍 Backend Python (FastAPI)
- **Container**: `telemetry_backend`
- **Porta**: `8001`
- **Framework**: FastAPI + Uvicorn
- **File principale**: `fetch_boe/api_server.py`

### 3. ⚛️ Frontend React (Vite)
- **Container**: `telemetry_frontend`
- **Porta**: `5173`
- **Framework**: React + Vite
- **Build Tool**: Vite con hot reload

## Requisiti

- Docker (versione 20.10+)
- Docker Compose (versione 2.0+)

## Avvio Rapido

### Opzione 1: Tutti i servizi in container (RACCOMANDATO)
```bash
./start_docker_services.sh
```

### Opzione 2: Setup Ibrido (se ci sono problemi di rete)
```bash
./start_hybrid_services.sh
```

### Fermare tutti i servizi
```bash
./stop_docker_services.sh
# oppure per il setup ibrido:
# Ctrl+C nello script attivo
```

## Comandi Docker Compose Manuali

### Costruisci e avvia tutti i servizi
```bash
docker-compose up -d --build
```

### Ferma tutti i servizi
```bash
docker-compose down
```

### Visualizza i log
```bash
# Tutti i servizi
docker-compose logs -f

# Servizio specifico
docker-compose logs -f backend
docker-compose logs -f frontend
docker-compose logs -f mqtt
```

### Riavvia un servizio specifico
```bash
docker-compose restart backend
docker-compose restart frontend
docker-compose restart mqtt
```

### Stato dei servizi
```bash
docker-compose ps
```

## Accesso ai Servizi

Dopo l'avvio, i servizi saranno accessibili ai seguenti indirizzi:

- **Frontend**: http://localhost:5173
- **Backend API**: http://localhost:8001
- **MQTT**: localhost:1883
- **MQTT WebSocket**: localhost:9001

## Sviluppo

### Hot Reload
Entrambi i servizi (backend e frontend) supportano il hot reload:
- **Backend**: Uvicorn rileva automaticamente le modifiche ai file Python
- **Frontend**: Vite rileva automaticamente le modifiche ai file React/TypeScript

### Modifica dei file
I file sorgente sono montati come volumi, quindi puoi modificare il codice direttamente e vedere le modifiche in tempo reale senza ricostruire i container.

## Troubleshooting

### Problema: Porta già in uso
```bash
# Verifica quali servizi stanno usando le porte
sudo netstat -tulpn | grep -E ':(1883|8001|5173|9001)'

# Ferma eventuali servizi in conflitto
./stop_docker_services.sh
```

### Problema: Container non si avvia
```bash
# Controlla i log per errori
docker-compose logs [nome_servizio]

# Ricostruisci i container
docker-compose down
docker-compose up -d --build
```

### Problema: Modifiche non riflesse
```bash
# Ricostruisci le immagini
docker-compose build --no-cache
docker-compose up -d
```

### Reset completo
```bash
# Ferma tutto e rimuovi container, immagini e volumi
docker-compose down -v --rmi all
./start_docker_services.sh
```

## File di Configurazione

### Docker Compose
- `docker-compose.yml` - Configurazione principale
- `telemetry_boe_backend/Dockerfile` - Immagine backend
- `telemetry_boe_frontend/Dockerfile` - Immagine frontend

### MQTT
- `mqtt/config/mosquitto.conf` - Configurazione Mosquitto

### Networking
Tutti i servizi comunicano attraverso la rete Docker `telemetry-network`, che permette la risoluzione dei nomi dei servizi (es. il backend può connettersi a MQTT usando `mqtt:1883`).

## Migrazione dal Setup Precedente

Se stavi utilizzando lo script `start_services.sh` precedente:

1. Ferma tutti i servizi esistenti:
   ```bash
   ./stop_services.sh
   ```

2. Avvia con Docker:
   ```bash
   ./start_docker_services.sh
   ```

I servizi saranno accessibili agli stessi indirizzi di prima, ma ora completamente containerizzati.

## Setup Ibrido (Fallback)

Se hai problemi di rete che impediscono il build dei container (errori DNS, timeout di connessione), usa il setup ibrido:

### Caratteristiche del Setup Ibrido
- **MQTT**: Container Docker (isolato, gestione automatica)
- **Backend**: Processo locale con ambiente virtuale Python
- **Frontend**: Processo locale con Node.js

### Vantaggi del Setup Ibrido
- Aggira i problemi di rete durante il build
- MQTT resta isolato in container per consistenza
- Backend e Frontend mantengono hot reload
- Facile debug dei servizi locali

### File per Setup Ibrido
- `docker-compose.hybrid.yml` - Solo MQTT in container
- `start_hybrid_services.sh` - Script di avvio ibrido 