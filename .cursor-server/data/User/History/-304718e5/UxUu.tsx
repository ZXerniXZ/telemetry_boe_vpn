import React, { useState, useEffect } from 'react';
import {
  Box,
  Paper,
  Typography,
  Button,
  Alert,
} from '@mui/material';
import { useAuth } from '../../shared/hooks/useAuth';
import { Navigate } from 'react-router-dom';

const AdminPage: React.FC = () => {
  const { user, isAuthenticated } = useAuth();
  
  console.log('AdminPage - User:', user);
  console.log('AdminPage - isAuthenticated:', isAuthenticated);
  console.log('AdminPage - user role:', user?.role);
  
  // Controllo di sicurezza: solo admin possono accedere
  if (!isAuthenticated) {
    console.log('AdminPage - Not authenticated, redirecting to login');
    return <Navigate to="/login" replace />;
  }
  
  if (user?.role !== 'admin') {
    console.log('AdminPage - Not admin, showing access denied');
    return (
      <Box sx={{ p: 3, textAlign: 'center' }}>
        <Typography variant="h4" color="error" sx={{ mb: 2 }}>
          Accesso Negato
        </Typography>
        <Typography variant="body1">
          Non hai i permessi per accedere a questa pagina.
        </Typography>
        <Button 
          variant="contained" 
          sx={{ mt: 2 }}
          onClick={() => window.history.back()}
        >
          Torna Indietro
        </Button>
      </Box>
    );
  }
  
  console.log('AdminPage - Admin access granted, loading page');
  
  return (
    <Box sx={{ p: 3 }}>
      <Typography variant="h4" component="h1" sx={{ mb: 3, fontWeight: 'bold', color: '#1976d2' }}>
        Gestione Utenti - Admin Panel
      </Typography>
      
      <Paper sx={{ p: 3 }}>
        <Typography variant="h6" sx={{ mb: 2 }}>
          Benvenuto, {user?.full_name}!
        </Typography>
        <Typography variant="body1" sx={{ mb: 2 }}>
          Sei loggato come amministratore del sistema.
        </Typography>
        <Typography variant="body2" color="text.secondary">
          Questa è una versione semplificata della pagina di gestione utenti.
        </Typography>
      </Paper>
      
      <Box sx={{ mt: 3 }}>
        <Alert severity="info">
          La pagina completa di gestione utenti sarà disponibile prossimamente.
        </Alert>
      </Box>
    </Box>
  );
};

export default AdminPage; 