// Configurazione URL per API e MQTT
// Modifica questi valori per cambiare l'indirizzo del server

export const API_CONFIG = {
  // Indirizzo del backend API tramite reverse proxy
  // In produzione: https://your-domain.com
  // In sviluppo: http://localhost
  BASE_URL: process.env.NODE_ENV === 'production' 
    ? 'https://localhost'  // Cambia con il tuo dominio
    : 'http://localhost',
  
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
  // Indirizzo WebSocket MQTT tramite reverse proxy
  // In produzione: wss://your-domain.com/mqtt
  // In sviluppo: ws://localhost/mqtt
  WS_URL: process.env.NODE_ENV === 'production'
    ? 'wss://localhost/mqtt'  // Cambia con il tuo dominio
    : 'ws://localhost/mqtt',
  
  // Configurazione client
  CLIENT_ID: 'telemetry_frontend',
  KEEPALIVE: 60,
  RECONNECT_PERIOD: 2000,
  CONNECT_TIMEOUT: 10000,
};

// Funzioni helper per costruire URL completi
export const getApiUrl = (endpoint: string): string => {
  return `${API_CONFIG.BASE_URL}${endpoint}`;
};

export const getMqttUrl = (): string => {
  return MQTT_CONFIG.WS_URL;
}; 