# Telemetry BOE - Docker Compose Setup

Questo progetto è stato configurato per utilizzare Docker Compose per gestire tutti i servizi in modo semplice e consistente.

## 🐳 Servizi Docker

Il progetto include i seguenti servizi containerizzati:

### 1. **MQTT Server** (Mosquitto)
- **Porta**: 1883 (MQTT), 9001 (WebSocket)
- **Immagine**: `eclipse-mosquitto:2.0`
- **Funzione**: Broker MQTT per la comunicazione in tempo reale

### 2. **Backend Python** (FastAPI)
- **Porta**: 8001
- **Immagine**: Custom build da `python:3.11-slim`
- **Funzione**: API REST per la gestione delle boe telemetriche

### 3. **Frontend React** (Vite)
- **Porta**: 5173
- **Immagine**: Custom build da `node:18-alpine`
- **Funzione**: Interfaccia web per il monitoraggio e controllo

## 🚀 Avvio Rapido

### Prerequisiti
- Docker
- Docker Compose

### Comandi Principali

```bash
# Avvia tutti i servizi
./docker-services.sh start

# Ferma tutti i servizi
./docker-services.sh stop

# Riavvia tutti i servizi
./docker-services.sh restart

# Mostra lo stato dei servizi
./docker-services.sh status

# Mostra i log in tempo reale
./docker-services.sh logs

# Ricostruisce le immagini
./docker-services.sh build

# Pulizia completa (rimuove tutto)
./docker-services.sh clean
```

## 📁 Struttura del Progetto

```
telemetry-boe/
├── docker-compose.yml          # Configurazione principale
├── docker-services.sh          # Script di gestione
├── mqtt/                       # Configurazione MQTT
│   ├── config/
│   │   └── mosquitto.conf
│   ├── data/                   # Dati persistenti MQTT
│   └── log/                    # Log MQTT
├── telemetry_boe_backend/
│   ├── Dockerfile              # Immagine backend
│   ├── requirements.txt
│   └── fetch_boe/
│       └── api_server.py
└── telemetry_boe_frontend/
    ├── Dockerfile              # Immagine frontend
    ├── package.json
    └── src/
```

## 🌐 URL di Accesso

Dopo l'avvio, i servizi saranno disponibili su:

- **Frontend**: http://localhost:5173
- **Backend API**: http://localhost:8001
- **MQTT**: localhost:1883
- **MQTT WebSocket**: localhost:9001

## ⚙️ Configurazione

### Variabili d'Ambiente

Il backend utilizza le seguenti variabili d'ambiente:

- `MQTT_HOST`: Host del broker MQTT (default: `mqtt`)
- `MQTT_PORT`: Porta del broker MQTT (default: `1883`)
- `SCAN_SUBNET`: Subnet per lo scan delle boe (default: `10.8.0.0/24`)
- `MIN_LAST_OCTET`: Ottetto minimo per lo scan (default: `30`)

Il frontend utilizza:

- `VITE_API_URL`: URL dell'API backend
- `VITE_MQTT_HOST`: Host del broker MQTT
- `VITE_MQTT_PORT`: Porta del broker MQTT
- `VITE_MQTT_WS_PORT`: Porta WebSocket del broker MQTT

### Rete Docker

I servizi comunicano attraverso una rete Docker dedicata (`telemetry_network`) con subnet `172.20.0.0/16`.

## 🔧 Sviluppo

### Modifiche al Codice

Per applicare modifiche al codice:

1. Modifica i file sorgente
2. Ricostruisci le immagini: `./docker-services.sh build`
3. Riavvia i servizi: `./docker-services.sh restart`

### Log e Debug

```bash
# Log di tutti i servizi
./docker-services.sh logs

# Log di un servizio specifico
docker-compose logs -f backend
docker-compose logs -f frontend
docker-compose logs -f mqtt
```

### Accesso ai Container

```bash
# Accesso al container backend
docker exec -it telemetry_backend bash

# Accesso al container frontend
docker exec -it telemetry_frontend sh
```

## 🛠️ Troubleshooting

### Problemi Comuni

1. **Porte già in uso**
   ```bash
   # Verifica porte in uso
   netstat -tlnp | grep -E "(8001|5173|1883|9001)"
   
   # Ferma servizi esistenti
   ./docker-services.sh stop
   ```

2. **Immagini non aggiornate**
   ```bash
   # Ricostruisci tutto
   ./docker-services.sh build
   ./docker-services.sh start
   ```

3. **Problemi di rete**
   ```bash
   # Verifica rete Docker
   docker network ls
   docker network inspect telemetry_network
   ```

### Pulizia Completa

```bash
# Rimuove tutto (container, volumi, immagini)
./docker-services.sh clean
```

## 📊 Monitoraggio

### Stato dei Servizi
```bash
./docker-services.sh status
```

### Risorse Docker
```bash
# Utilizzo risorse
docker stats

# Spazio disco
docker system df
```

## 🔒 Sicurezza

- I container non girano come root
- Le porte sono esposte solo localmente
- MQTT permette connessioni anonime (configurabile)
- I volumi sono montati per persistenza dei dati

## 📝 Note

- I dati MQTT sono persistenti nella directory `mqtt/data/`
- I log sono disponibili in `mqtt/log/`
- Il database SQLite del backend è montato come volume
- Il frontend è configurato per modalità sviluppo con hot reload 