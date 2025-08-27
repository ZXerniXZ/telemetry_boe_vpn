import React, { createContext, useContext, useEffect, useMemo, useRef, useState } from 'react';
import mqtt from 'mqtt';

interface MqttContextType {
  client: ReturnType<typeof mqtt.connect> | null;
  connected: boolean;
}

const MqttContext = createContext<MqttContextType>({ client: null, connected: false });

export function useMqtt() {
  return useContext(MqttContext);
}

export const MqttProvider: React.FC<{ children: React.ReactNode }> = ({ children }) => {
  const [connected, setConnected] = useState(false);
  const clientRef = useRef<ReturnType<typeof mqtt.connect> | null>(null);

  const url = import.meta.env.VITE_MQTT_URL;
  const username = import.meta.env.VITE_MQTT_USERNAME;
  const password = import.meta.env.VITE_MQTT_PASSWORD;
  
  // Debug log per verificare l'URL MQTT
  console.log('🔍 MQTT Provider - URL:', url);
  console.log('🔍 MQTT Provider - Username:', username);
  console.log('🔍 MQTT Provider - Password:', password ? '***' : 'none');

  useEffect(() => {
    if (!url) {
      console.error('VITE_MQTT_URL non definito');
      return;
    }
    
    // Evita connessioni multiple
    if (clientRef.current) {
      console.log('🔍 MQTT Provider - Client già esistente, pulisco...');
      clientRef.current.end(true);
      clientRef.current = null;
    }
    
    console.log('🔍 MQTT Provider - Tentativo connessione a:', url);
    const client = mqtt.connect(url, {
      username,
      password,
      reconnectPeriod: 0, // Disabilita riconnessione automatica
      connectTimeout: 10_000,
      clean: true,
      keepalive: 60,
      protocolVersion: 4, // Forza MQTT 3.1.1
    });
    clientRef.current = client;
    client.on('connect', () => {
      console.log('✅ MQTT Provider - Connesso con successo');
      setConnected(true);
    });
    client.on('reconnect', () => {
      console.log('🔄 MQTT Provider - Riconnessione...');
      setConnected(false);
    });
    client.on('close', () => {
      console.log('🔌 MQTT Provider - Connessione chiusa');
      setConnected(false);
    });
    client.on('error', (error) => {
      console.error('❌ MQTT Provider - Errore:', error);
    });
    return () => {
      if (client) {
        console.log('🔍 MQTT Provider - Cleanup, disconnetto client');
        client.end(true);
      }
    };
  }, [url]); // Rimuovi username e password dalle dipendenze

  const value = useMemo(() => ({ client: clientRef.current, connected }), [connected]);

  return <MqttContext.Provider value={value}>{children}</MqttContext.Provider>;
};
