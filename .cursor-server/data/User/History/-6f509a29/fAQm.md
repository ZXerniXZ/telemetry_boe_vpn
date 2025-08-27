# Script di Avvio e Gestione Servizi

Questo progetto include script per gestire facilmente l'avvio e l'arresto di tutti i servizi.

## Script Disponibili

### 🚀 `start_services.sh` - Avvio Tutti i Servizi
Avvia automaticamente:
- **Server MQTT** (Mosquitto) con Docker sulla porta **1883** (MQTT) e **9001** (WebSocket)
- **Backend Python** (FastAPI) con uvicorn sulla porta **8001**
- **Frontend React** (Vite) sulla porta **5173** con host **0.0.0.0**

### 🛑 `stop_services.sh` - Ferma Tutti i Servizi
Ferma tutti i processi in esecuzione in modo pulito.

## Come Usare

### Primo Avvio
1. Assicurati di essere nella directory root del progetto
2. Rendi eseguibili gli script:
   ```bash
   chmod +x start_services.sh stop_services.sh
   ```
3. Avvia tutti i servizi:
   ```bash
   ./start_services.sh
   ```

### Avvii Successivi
```bash
./start_services.sh
```

### Fermare i Servizi
```bash
./stop_services.sh
```

## Cosa Fa lo Script di Avvio

1. **Verifica struttura progetto** - Controlla che le directory `telemetry_boe_backend` e `telemetry_boe_frontend` esistano
2. **Setup Server MQTT**:
   - Verifica che Docker e Docker Compose siano installati
   - Avvia il server Mosquitto con Docker Compose
   - Espone porte 1883 (MQTT) e 9001 (WebSocket)
3. **Setup Backend Python**:
   - Crea ambiente virtuale se non esiste
   - Installa dipendenze Python se necessario
   - Avvia il server con uvicorn sulla porta 8001
4. **Setup Frontend React**:
   - Installa dipendenze Node.js se necessario
   - Avvia il server di sviluppo Vite
5. **Verifica servizi** - Controlla che tutti i servizi siano attivi
6. **Gestione interruzioni** - Gestisce Ctrl+C per fermare tutto pulitamente

## Porte Utilizzate

- **Server MQTT**: localhost:1883
- **MQTT WebSocket**: localhost:9001
- **Backend API**: http://localhost:8001
- **Frontend**: http://localhost:5173

## Gestione Errori

- Lo script si ferma automaticamente se c'è un errore
- Mostra messaggi colorati per facilitare il debug
- Gestisce automaticamente l'interruzione con Ctrl+C

## Note

- Il backend utilizza uvicorn con reload automatico per lo sviluppo
- Il frontend utilizza Vite per hot reload
- Tutti i processi vengono avviati in background
- Lo script rimane attivo per mantenere i servizi in esecuzione 