# 🌐 Accesso Esterno al Sistema Telemetry BOE

## ✅ Configurazione Completata

Il sistema è stato configurato per l'accesso esterno con le seguenti modifiche:

### 🔧 Modifiche Apportate:

1. **File `.env` del Frontend aggiornato**:
   ```
   VITE_MQTT_URL=ws://18.198.0.86:9001
   VITE_API_URL=http://18.198.0.86:8001
   ```

2. **Firewall UFW configurato**:
   - Porta 5173 (Frontend) ✅
   - Porta 8001 (Backend) ✅
   - Porta 1883 (MQTT) ✅
   - Porta 9001 (MQTT WebSocket) ✅

3. **Servizi in ascolto su 0.0.0.0**:
   - Tutti i servizi sono configurati per accettare connessioni esterne

## 🌍 URL di Accesso

### Per Dispositivi Esterni alla VPN:
- **🌐 Frontend**: http://18.198.0.86:5173
- **🔧 Backend API**: http://18.198.0.86:8001
- **📡 MQTT WebSocket**: ws://18.198.0.86:9001
- **📡 MQTT**: 18.198.0.86:1883

### Per Dispositivi nella VPN:
- **🌐 Frontend**: http://localhost:5173
- **🔧 Backend API**: http://localhost:8001
- **📡 MQTT WebSocket**: ws://localhost:9001
- **📡 MQTT**: localhost:1883

## ⚠️ Possibili Problemi

Se l'accesso esterno non funziona, potrebbe essere necessario:

### 1. Firewall del Provider Cloud
Se stai usando DigitalOcean, AWS, o altri provider cloud, potresti dover:
- Aprire le porte nel pannello di controllo del provider
- Configurare Security Groups o Network ACL
- Verificare che le porte non siano bloccate a livello di datacenter

### 2. Verifica Manuale
Per testare l'accesso esterno:
```bash
# Test Frontend
curl http://18.198.0.86:5173

# Test Backend
curl http://18.198.0.86:8001/scan

# Test MQTT (con client MQTT)
mosquitto_pub -h 18.198.0.86 -p 1883 -t test -m "hello"
```

## 🔒 Sicurezza

⚠️ **Attenzione**: L'accesso esterno rende il sistema visibile su Internet. Considera:
- Implementare autenticazione
- Usare HTTPS/WSS per le connessioni
- Limitare l'accesso a IP specifici se necessario
- Monitorare gli accessi

## 🛠️ Comandi Utili

```bash
# Verifica stato servizi
./test_external_access.sh

# Riavvio servizi
./stop_services.sh && ./start_services.sh

# Verifica firewall
ufw status

# Verifica porte in ascolto
ss -tlnp | grep -E "(5173|8001|1883|9001)"
``` 