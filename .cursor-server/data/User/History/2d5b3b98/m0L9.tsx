import React from 'react';
import { Navigate } from 'react-router-dom';
import { Box, Typography, Alert } from '@mui/material';
import { useAuth } from '../hooks/useAuth';

interface AdminRouteProps {
  children: React.ReactNode;
}

const AdminRoute: React.FC<AdminRouteProps> = ({ children }) => {
  const { user, loading } = useAuth();

  // Se sta caricando, mostra loading
  if (loading) {
    return (
      <Box sx={{ p: 3, textAlign: 'center' }}>
        <Typography>Caricamento...</Typography>
      </Box>
    );
  }

  // Se non c'è utente o non è admin, reindirizza
  if (!user || user.role !== 'admin') {
    return (
      <Box sx={{ p: 3, maxWidth: 600, mx: 'auto', mt: 4 }}>
        <Alert severity="error" sx={{ mb: 2 }}>
          <Typography variant="h6" component="div">
            Accesso Negato
          </Typography>
          <Typography>
            Non hai i permessi necessari per accedere a questa pagina. 
            Solo gli amministratori possono gestire gli utenti.
          </Typography>
        </Alert>
        <Typography variant="body2" color="text.secondary">
          Se ritieni che questo sia un errore, contatta l'amministratore del sistema.
        </Typography>
      </Box>
    );
  }

  // Se è admin, mostra il contenuto
  return <>{children}</>;
};

export default AdminRoute; 