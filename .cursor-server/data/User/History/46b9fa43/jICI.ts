import { useState, useEffect } from 'react';
import { getApiUrl, API_CONFIG } from '../../config/api';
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
    
    console.log('useAuth - Token:', token);
    console.log('useAuth - User:', user);
    
    if (token && user) {
      try {
        const userData = JSON.parse(user);
        console.log('useAuth - Parsed user data:', userData);
        setAuthState({
          isAuthenticated: true,
          user: userData,
          loading: false,
        });
      } catch (error) {
        console.error('useAuth - Error parsing user data:', error);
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
      console.log('useAuth - No token or user found');
      setAuthState({
        isAuthenticated: false,
        user: null,
        loading: false,
      });
    }
  }, []);

  const login = async (username: string, password: string): Promise<{ success: boolean; error?: string }> => {
    try {
      const response = await fetch(getApiUrl(API_CONFIG.AUTH.LOGIN), {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
        },
        body: JSON.stringify({ username, password }),
      });

      if (response.ok) {
        const data = await response.json();
        const { access_token, user } = data;

        console.log('useAuth - Login successful:', { access_token, user });

        // Salva nel localStorage
        localStorage.setItem(AUTH_CONFIG.session.tokenKey, access_token);
        localStorage.setItem(AUTH_CONFIG.session.userKey, JSON.stringify(user));

        console.log('useAuth - Saved to localStorage');

        setAuthState({
          isAuthenticated: true,
          user,
          loading: false,
        });

        return { success: true };
      } else {
        const error = await response.json();
        return { success: false, error: error.detail || 'Credenziali non valide' };
      }
    } catch (error) {
      return { success: false, error: 'Errore di connessione al server' };
    }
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
      const response = await fetch(getApiUrl(API_CONFIG.AUTH.REGISTER), {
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