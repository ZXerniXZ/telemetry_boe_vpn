import { useState, useEffect } from 'react';

interface User {
  username: string;
  role: string;
}

interface AuthState {
  isAuthenticated: boolean;
  user: User | null;
  loading: boolean;
}

// Credenziali hardcoded (in produzione andrebbero gestite dal backend)
const VALID_CREDENTIALS = [
  { username: 'admin', password: 'admin123', role: 'admin' },
  { username: 'user', password: 'user123', role: 'user' },
  { username: 'operator', password: 'operator123', role: 'operator' },
];

export const useAuth = () => {
  const [authState, setAuthState] = useState<AuthState>({
    isAuthenticated: false,
    user: null,
    loading: true,
  });

  // Controlla se l'utente è già autenticato al caricamento
  useEffect(() => {
    const token = localStorage.getItem('auth_token');
    const user = localStorage.getItem('auth_user');
    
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
        localStorage.removeItem('auth_token');
        localStorage.removeItem('auth_user');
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
        const credential = VALID_CREDENTIALS.find(
          cred => cred.username === username && cred.password === password
        );

        if (credential) {
          const user = { username: credential.username, role: credential.role };
          const token = btoa(`${username}:${Date.now()}`); // Token semplice

          // Salva nel localStorage
          localStorage.setItem('auth_token', token);
          localStorage.setItem('auth_user', JSON.stringify(user));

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
    localStorage.removeItem('auth_token');
    localStorage.removeItem('auth_user');
    setAuthState({
      isAuthenticated: false,
      user: null,
      loading: false,
    });
  };

  return {
    ...authState,
    login,
    logout,
  };
}; 