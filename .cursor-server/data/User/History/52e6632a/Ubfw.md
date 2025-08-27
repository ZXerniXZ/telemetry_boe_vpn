# 🔧 Configurazione Sistema per VPN (10.8.0.9)

## 📋 Riepilogo Modifiche

Tutte le connessioni API e MQTT sono state configurate per utilizzare l'indirizzo IP `10.8.0.9` invece di `localhost`.

## 🔄 Modifiche Backend

### 1. **shared.py** - Configurazione MQTT
```python
# Aggiunta costante per host MQTT
MQTT_HOST = os.environ.get("MQTT_HOST", "10.8.0.9")
```

### 2. **api_server.py** - Connessioni MQTT e CORS
```python
# Import aggiornato
from fetch_boe.shared import (
    MQTT_HOST, MQTT_PORT, MQTT_TOPIC_FMT, MQTT_QOS, MQTT_RETAIN, LOG_LEVEL, 
    PUBLISH_INTERVAL, HEARTBEAT_HZ, HEARTBEAT_PERIOD, DEVICE_TIMEOUT,
    VAI_A_RETRY_SEC, VAI_A_TOLERANCE_METERS, VAI_A_TIMEOUT_SEC
)

# Connessioni MQTT aggiornate
client.connect(MQTT_HOST, MQTT_PORT, keepalive=5)

# CORS aggiornato
allow_origins=[
    "http://localhost:5173",
    "http://165.227.133.135:5173", 
    "http://18.198.0.86:5173",
    "http://127.0.0.1:5173",
    "http://0.0.0.0:5173",
    "http://10.8.0.9:5173"  # ← NUOVO
],
```

### 3. **fetch_script.py** - Connessioni MQTT e CORS
```python
# Import aggiornato
from fetch_boe.shared import (
    stop_event, MQTT_HOST, MQTT_PORT, MQTT_TOPIC_FMT, MQTT_QOS, MQTT_RETAIN, LOG_LEVEL, 
    PUBLISH_INTERVAL, HEARTBEAT_HZ, HEARTBEAT_PERIOD, DEVICE_TIMEOUT
)

# Connessioni MQTT aggiornate
client.connect(MQTT_HOST, MQTT_PORT, keepalive=5)
client.connect(MQTT_HOST, MQTT_PORT, keepalive=30)

# CORS aggiornato
allow_origins=["http://localhost:5173", "http://10.8.0.9:5173"],
```

## 🌐 Modifiche Frontend

### 1. **config/api.ts** - Configurazione Centralizzata
```typescript
export const API_CONFIG = {
  // Indirizzo del backend API
  BASE_URL: 'http://10.8.0.9:8001',
  
  // Endpoint specifici
  AUTH: {
    LOGIN: '/auth/login',
    REGISTER: '/auth/register',
    USERS: '/auth/users',
  },
  
  BOA: {
    SCAN: '/scan',
    ADD: '/aggiungiboa',
    REMOVE: '/rimuoviboa',
    VAIA: '/vaia',
    STOP_VAIA: '/stop_vaia',
    CHANGE_STATE: '/cambia_stato',
    IS_GOING: '/isgoing',
  }
};

export const MQTT_CONFIG = {
  // Indirizzo WebSocket MQTT
  WS_URL: 'ws://10.8.0.9:9001',
  
  // Configurazione client
  CLIENT_ID: 'telemetry_frontend',
  KEEPALIVE: 60,
  RECONNECT_PERIOD: 2000,
  CONNECT_TIMEOUT: 10000,
};
```

### 2. **File Aggiornati per Usare la Configurazione**
- `src/shared/hooks/useAuth.ts` - Login e registrazione
- `src/shared/hooks/useBoas.ts` - Gestione boe
- `src/shared/hooks/mqtt/useBoas.ts` - Gestione boe MQTT
- `src/features/map/MapView.tsx` - Controllo boe
- `src/features/regatta/RegattaFieldDetailPage.tsx` - Comandi regata
- `src/shared/hooks/MqttProvider.tsx` - Connessione MQTT
- `src/shared/hooks/mqtt/MqttProvider.tsx` - Connessione MQTT

## 🐳 Modifiche Docker

### **docker-compose.yml** - Esposizione Porte
```yaml
version: '3.3'
services:
  mosquitto:
    image: eclipse-mosquitto:2.0
    ports:
      - "0.0.0.0:1883:1883"  # ← Modificato
      - "0.0.0.0:9001:9001"  # ← Modificato
    volumes:
      - ./mosquitto/config:/mosquitto/config
      - ./mosquitto/data:/mosquitto/data
      - ./mosquitto/log:/mosquitto/log
```

## ✅ Test Completati

### **Backend API**
- ✅ `http://10.8.0.9:8001` - Risponde correttamente
- ✅ Login API funziona: `admin`/`admin123`
- ✅ Token generato correttamente

### **Frontend**
- ✅ `http://10.8.0.9:5173` - Risponde correttamente
- ✅ HTML caricato correttamente

### **MQTT Server**
- ✅ `10.8.0.9:1883` - Connessione TCP MQTT
- ✅ `10.8.0.9:9001` - Connessione WebSocket MQTT
- ✅ Container Docker attivo

## 🚀 Come Usare

### **Accesso dal Browser**
1. Apri il browser e vai su: `http://10.8.0.9:5173`
2. Usa le credenziali: `admin` / `admin123`
3. Il sistema dovrebbe funzionare completamente

### **Accesso da Altri Dispositivi VPN**
- Tutti i dispositivi nella rete VPN `10.8.0.0/24` possono accedere
- Backend: `http://10.8.0.9:8001`
- Frontend: `http://10.8.0.9:5173`
- MQTT: `10.8.0.9:1883` (TCP) / `10.8.0.9:9001` (WebSocket)

## 🔧 Variabili d'Ambiente (Opzionali)

Se necessario, è possibile sovrascrivere la configurazione con variabili d'ambiente:

```bash
# Backend
export MQTT_HOST=10.8.0.9

# Frontend (se si vuole usare .env)
VITE_API_URL=http://10.8.0.9:8001
VITE_MQTT_URL=ws://10.8.0.9:9001
```

## 📝 Note

- Tutte le modifiche sono retrocompatibili con `localhost`
- La configurazione è centralizzata nel file `config/api.ts`
- Il sistema funziona sia in locale che in VPN
- Le credenziali di default rimangono: `admin` / `admin123`

---
**Configurazione completata con successo! 🎉** 