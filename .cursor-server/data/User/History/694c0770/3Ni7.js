const WebSocket = require('ws');
const http = require('http');
const url = require('url');

// Configurazione
const PROXY_PORT = 8080;
const MQTT_WS_URL = 'ws://localhost:9001';

// Creazione del server HTTP
const server = http.createServer((req, res) => {
  res.writeHead(200, { 'Content-Type': 'text/plain' });
  res.end('MQTT WebSocket Proxy is running\n');
});

// Creazione del server WebSocket
const wss = new WebSocket.Server({ server });

wss.on('connection', (ws, req) => {
  console.log('Nuova connessione WebSocket dal client');
  
  // Connessione al server MQTT
  const mqttWs = new WebSocket(MQTT_WS_URL);
  
  mqttWs.on('open', () => {
    console.log('Connesso al server MQTT');
  });
  
  mqttWs.on('message', (data) => {
    // Inoltra i messaggi dal server MQTT al client
    if (ws.readyState === WebSocket.OPEN) {
      ws.send(data);
    }
  });
  
  mqttWs.on('close', () => {
    console.log('Connessione MQTT chiusa');
    if (ws.readyState === WebSocket.OPEN) {
      ws.close();
    }
  });
  
  mqttWs.on('error', (error) => {
    console.error('Errore connessione MQTT:', error);
    if (ws.readyState === WebSocket.OPEN) {
      ws.close();
    }
  });
  
  // Gestione messaggi dal client
  ws.on('message', (data) => {
    // Inoltra i messaggi dal client al server MQTT
    if (mqttWs.readyState === WebSocket.OPEN) {
      mqttWs.send(data);
    }
  });
  
  ws.on('close', () => {
    console.log('Connessione client chiusa');
    mqttWs.close();
  });
  
  ws.on('error', (error) => {
    console.error('Errore connessione client:', error);
    mqttWs.close();
  });
});

server.listen(PROXY_PORT, '0.0.0.0', () => {
  console.log(`MQTT WebSocket Proxy in ascolto su porta ${PROXY_PORT}`);
  console.log(`Connesso al server MQTT su ${MQTT_WS_URL}`);
}); 