import { useState, useEffect } from 'react';
import AUTH_CONFIG from '../../config/auth';

interface User {
  id: number;
  username: string;
  email: string;
  role: string;
  full_name: string;
  created_at: string;
  last_login?: string;
  is_active: boolean;
}

interface AuthState {
  isAuthenticated: boolean;
  user: User | null;
  loading: boolean;
}

interface RegisterData {
  username: string;
  password: string;
  email: string;
  full_name: string;
  phone?: string;
}

export const useAuth = () => {
  const [authState, setAuthState] = useState<AuthState>({
    isAuthenticated: false,
    user: null,
    loading: true,
  });

  // Controlla se l'utente è già autenticato al caricamento
  useEffect(() => {
    const token = localStorage.getItem(AUTH_CONFIG.session.tokenKey);
    const user = localStorage.getItem(AUTH_CONFIG.session.userKey);
    
    if (token && user) {
      try {
        const userData = JSON.parse(user);
        setAuthState({
          isAuthenticated: true,
          user: userData,
          loading: false,
        });
      } catch (error) {
        // Token o user data corrotti, rimuovi
        localStorage.removeItem(AUTH_CONFIG.session.tokenKey);
        localStorage.removeItem(AUTH_CONFIG.session.userKey);
        setAuthState({
          isAuthenticated: false,
          user: null,
          loading: false,
        });
      }
    } else {
      setAuthState({
        isAuthenticated: false,
        user: null,
        loading: false,
      });
    }
  }, []);

  const login = async (username: string, password: string): Promise<{ success: boolean; error?: string }> => {
    // Simula una chiamata API
    return new Promise((resolve) => {
      setTimeout(() => {
        const credential = AUTH_CONFIG.credentials.find(
          (cred: any) => cred.username === username && cred.password === password
        );

        if (credential) {
          const user = { 
            id: 0,
            username: credential.username, 
            email: '',
            role: credential.role,
            full_name: credential.username,
            created_at: new Date().toISOString(),
            is_active: true
          };
          const token = btoa(`${username}:${Date.now()}`); // Token semplice

          // Salva nel localStorage
          localStorage.setItem(AUTH_CONFIG.session.tokenKey, token);
          localStorage.setItem(AUTH_CONFIG.session.userKey, JSON.stringify(user));

          setAuthState({
            isAuthenticated: true,
            user,
            loading: false,
          });

          resolve({ success: true });
        } else {
          resolve({ 
            success: false, 
            error: 'Username o password non validi' 
          });
        }
      }, 1000); // Simula delay di rete
    });
  };

  const logout = () => {
    localStorage.removeItem(AUTH_CONFIG.session.tokenKey);
    localStorage.removeItem(AUTH_CONFIG.session.userKey);
    setAuthState({
      isAuthenticated: false,
      user: null,
      loading: false,
    });
  };

  const register = async (userData: RegisterData): Promise<{ success: boolean; error?: string }> => {
    try {
      const response = await fetch('http://localhost:8001/auth/register', {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
        },
        body: JSON.stringify(userData),
      });

      if (response.ok) {
        const user = await response.json();
        return { success: true };
      } else {
        const error = await response.json();
        return { success: false, error: error.detail || 'Errore durante la registrazione' };
      }
    } catch (error) {
      return { success: false, error: 'Errore di connessione al server' };
    }
  };

  return {
    ...authState,
    login,
    logout,
    register,
  };
}; 