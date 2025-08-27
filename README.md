# Telemetry BOE - Sistema Containerizzato

Sistema completo per il monitoraggio e controllo delle boe telemetriche, completamente containerizzato con Docker Compose.

## 🚀 Avvio Rapido

### Prerequisiti
- Docker
- Docker Compose

### Comandi Principali

```bash
# Costruisci le immagini Docker (ottimizzate per VPN)
./build_for_vpn.sh

# Avvia tutti i servizi
./start_docker_services.sh

# Ferma tutti i servizi
./stop_docker_services.sh
```

## 📦 Servizi

### 1. MQTT Server (Mosquitto)
- **Porta**: 1883 (MQTT), 9001 (WebSocket)
- **Container**: `telemetry_mqtt`
- **Configurazione**: `mqtt/config/mosquitto.conf`

### 2. Backend Python (FastAPI)
- **Porta**: 8001
- **Container**: `telemetry_backend`
- **API Docs**: http://localhost:8001/docs
- **Hot Reload**: Attivo per sviluppo

### 3. Frontend React (Vite)
- **Porta**: 5173
- **Container**: `telemetry_frontend`
- **URL**: http://localhost:5173
- **Hot Reload**: Attivo per sviluppo

## 🔧 Configurazione

### CORS
Il backend è configurato per permettere richieste da:
- `localhost:5173`
- Indirizzi VPN (10.8.0.9, 10.19.0.9, etc.)
- Reti Docker interne
- In ambiente Docker: tutte le origini (*)

### Rete
- **Backend**: http://localhost:8001
- **Frontend**: http://localhost:5173
- **MQTT**: localhost:1883
- **MQTT WebSocket**: localhost:9001

## 📁 Struttura Progetto

```
telemetry_boe/
├── docker-compose.yml          # Configurazione principale
├── build_for_vpn.sh           # Build ottimizzato per VPN
├── start_docker_services.sh   # Avvio servizi
├── stop_docker_services.sh    # Fermata servizi
├── DOCKER_README.md           # Documentazione dettagliata
├── telemetry_boe_backend/     # Backend Python
├── telemetry_boe_frontend/    # Frontend React
└── mqtt/                      # Configurazione MQTT
```

## 🐛 Risoluzione Problemi

### Problemi di Rete (VPN)
Il sistema è ottimizzato per ambienti VPN con:
- Timeout estesi per pip/npm
- Configurazione DNS esplicita
- Build con `--network=host`

### CORS Issues
Se riscontri errori CORS, verifica che:
1. Il backend sia in esecuzione
2. L'indirizzo del frontend sia nella lista CORS
3. I container siano nella stessa rete Docker

## 📚 Documentazione

- `DOCKER_README.md` - Guida completa Docker
- `DOCKER_CONTAINERIZATION_SUCCESS.md` - Report di successo
- Backend API: http://localhost:8001/docs

## 🎯 Status

✅ **Sistema completamente containerizzato e funzionante**
✅ **Ottimizzato per ambienti VPN**
✅ **Hot reload attivo per sviluppo**
✅ **CORS configurato correttamente** 