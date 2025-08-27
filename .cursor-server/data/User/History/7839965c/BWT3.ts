// Configurazione URL per API e MQTT
// Modifica questi valori per cambiare l'indirizzo del server

export const API_CONFIG = {
  // Indirizzo del backend API - usa HTTPS in produzione, HTTP in sviluppo
  BASE_URL: import.meta.env.PROD 
    ? 'https://vrbuoycs.sophyai.io/api'
    : 'http://localhost:8001',
  
  // Endpoint specifici
  AUTH: {
    LOGIN: '/auth/login',
    REGISTER: '/auth/register',
    USERS: '/auth/users',
    USERS_LIST: '/auth/users/list',
    DELETE_USER: '/auth/users',
    UPDATE_USER: '/auth/users',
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
  // Indirizzo WebSocket MQTT - usa WSS in produzione, WS in sviluppo
  WS_URL: import.meta.env.PROD 
    ? 'wss://vrbuoycs.sophyai.io/mqtt'
    : 'ws://localhost:9001',
  
  // Configurazione client
  CLIENT_ID: 'telemetry_frontend',
  KEEPALIVE: 60,
  RECONNECT_PERIOD: 2000,
  CONNECT_TIMEOUT: 10000,
};

// Funzioni helper per costruire URL completi
export const getApiUrl = (endpoint: string): string => {
  // Rimuovi /api dal BASE_URL se presente nell'endpoint
  const baseUrl = API_CONFIG.BASE_URL.replace(/\/api$/, '');
  return `${baseUrl}${endpoint}`;
};

export const getMqttUrl = (): string => {
  return MQTT_CONFIG.WS_URL;
}; 