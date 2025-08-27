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

  useEffect(() => {
    if (!url) {
      console.error('VITE_MQTT_URL non definito');
      return;
    }
    
    // Evita connessioni multiple
    if (clientRef.current) {
      clientRef.current.end(true);
      clientRef.current = null;
    }
    const client = mqtt.connect(url, {
      username,
      password,
      reconnectPeriod: 0, // Disabilita riconnessione automatica
      connectTimeout: 10_000,
      clean: true,
      keepalive: 60,
    });
    clientRef.current = client;
    client.on('connect', () => {
      setConnected(true);
    });
    client.on('reconnect', () => {
      setConnected(false);
    });
    client.on('close', () => {
      setConnected(false);
    });
    client.on('error', (error) => {
      console.error('MQTT Error:', error);
    });
    return () => {
      if (client) {
        client.end(true);
      }
    };
  }, [url]); // Rimuovi username e password dalle dipendenze

  const value = useMemo(() => ({ client: clientRef.current, connected }), [connected]);

  return <MqttContext.Provider value={value}>{children}</MqttContext.Provider>;
};
