// Configurazione credenziali di accesso
// In produzione, queste dovrebbero essere gestite dal backend

export const AUTH_CONFIG = {
  // Configurazione sessioni
  session: {
    tokenKey: 'auth_token',
    userKey: 'auth_user',
    // Durata sessione in millisecondi (24 ore)
    maxAge: 24 * 60 * 60 * 1000,
  },
  
  // Classificazione utenti e ruoli
  userTypes: {
    admin: {
      name: 'Amministratore Sistema',
      description: 'Accesso completo a tutte le funzionalità',
      permissions: ['read', 'write', 'delete', 'manage_users', 'system_config'],
      color: '#d32f2f',
      icon: 'admin_panel_settings'
    },
    operator: {
      name: 'Operatore',
      description: 'Gestione boe e navigazione',
      permissions: ['read', 'write', 'manage_boats'],
      color: '#1976d2',
      icon: 'directions_boat'
    },
    user: {
      name: 'Utente Standard',
      description: 'Visualizzazione e controllo base',
      permissions: ['read', 'write'],
      color: '#388e3c',
      icon: 'person'
    },
    viewer: {
      name: 'Visualizzatore',
      description: 'Solo visualizzazione dati',
      permissions: ['read'],
      color: '#f57c00',
      icon: 'visibility'
    }
  },
  
  // Stati utente
  userStatus: {
    active: {
      name: 'Attivo',
      color: '#4caf50',
      description: 'Utente attivo e operativo'
    },
    inactive: {
      name: 'Inattivo',
      color: '#f44336',
      description: 'Utente disabilitato'
    },
    pending: {
      name: 'In Attesa',
      color: '#ff9800',
      description: 'Registrazione in attesa di approvazione'
    }
  }
};

export default AUTH_CONFIG; 