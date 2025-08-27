// Configurazione credenziali di accesso
// In produzione, queste dovrebbero essere gestite dal backend

export const AUTH_CONFIG = {
  // Credenziali di default
  credentials: [
    { username: 'admin', password: 'admin123', role: 'admin' },
    { username: 'user', password: 'user123', role: 'user' },
    { username: 'operator', password: 'operator123', role: 'operator' },
  ],
  
  // Configurazione sessioni
  session: {
    tokenKey: 'auth_token',
    userKey: 'auth_user',
    // Durata sessione in millisecondi (24 ore)
    maxAge: 24 * 60 * 60 * 1000,
  },
  
  // Ruoli e permessi
  roles: {
    admin: {
      name: 'Amministratore',
      permissions: ['read', 'write', 'delete', 'manage_users'],
    },
    user: {
      name: 'Utente',
      permissions: ['read', 'write'],
    },
    operator: {
      name: 'Operatore',
      permissions: ['read', 'write'],
    },
    visualizzatore: {
      name: 'Visualizzatore',
      permissions: ['read'],
    },
  },
};

export default AUTH_CONFIG; 