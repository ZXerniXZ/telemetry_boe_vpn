import React, { useState, useEffect } from 'react';
import {
  Box,
  Paper,
  Typography,
  Table,
  TableBody,
  TableCell,
  TableContainer,
  TableHead,
  TableRow,
  Button,
  IconButton,
  Chip,
  Dialog,
  DialogTitle,
  DialogContent,
  DialogActions,
  TextField,
  FormControl,
  InputLabel,
  Select,
  MenuItem,
  Alert,
  Fab,
  Tooltip,
  Avatar,
  Switch,
  FormControlLabel,
  Grid,
  Card,
  CardContent,
  Divider
} from '@mui/material';
import {
  Add as AddIcon,
  Edit as EditIcon,
  Delete as DeleteIcon,
  AdminPanelSettings,
  DirectionsBoat,
  Person,
  Visibility,
  CheckCircle,
  Cancel,
  Schedule
} from '@mui/icons-material';
import { AUTH_CONFIG } from '../../config/auth';
import { getApiUrl } from '../../config/api';
import { useAuth } from '../../shared/hooks/useAuth';
import { Navigate } from 'react-router-dom';

interface User {
  id: number;
  username: string;
  email: string;
  role: string;
  full_name: string;
  created_at: string;
  last_login?: string;
  is_active: boolean;
  phone?: string;
}

interface UserFormData {
  username: string;
  email: string;
  password: string;
  role: string;
  full_name: string;
  phone: string;
  is_active: boolean;
}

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
  
  const [users, setUsers] = useState<User[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string>('');
  const [dialogOpen, setDialogOpen] = useState(false);
  const [editingUser, setEditingUser] = useState<User | null>(null);
  const [formData, setFormData] = useState<UserFormData>({
    username: '',
    email: '',
    password: '',
    role: 'user',
    full_name: '',
    phone: '',
    is_active: true
  });

  // Carica la lista utenti
  const loadUsers = async () => {
    try {
      console.log('AdminPage - Loading users...');
      setLoading(true);
      const response = await fetch(getApiUrl('/auth/users'));
      console.log('AdminPage - Response status:', response.status);
      if (response.ok) {
        const data = await response.json();
        console.log('AdminPage - Users loaded:', data);
        setUsers(data);
      } else {
        console.error('AdminPage - Error loading users:', response.status);
        setError('Errore nel caricamento utenti');
      }
    } catch (err) {
      console.error('AdminPage - Connection error:', err);
      setError('Errore di connessione');
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    console.log('AdminPage - useEffect triggered');
    loadUsers();
  }, []);

  // Gestione form
  const handleInputChange = (field: keyof UserFormData) => (
    e: React.ChangeEvent<HTMLInputElement | { value: unknown }>
  ) => {
    const value = e.target.value;
    setFormData(prev => ({
      ...prev,
      [field]: field === 'is_active' ? Boolean(value) : String(value)
    }));
  };

  const resetForm = () => {
    setFormData({
      username: '',
      email: '',
      password: '',
      role: 'user',
      full_name: '',
      phone: '',
      is_active: true
    });
    setEditingUser(null);
  };

  const openCreateDialog = () => {
    resetForm();
    setDialogOpen(true);
  };

  const openEditDialog = (user: User) => {
    setEditingUser(user);
    setFormData({
      username: user.username,
      email: user.email,
      password: '', // Non mostrare password esistente
      role: user.role,
      full_name: user.full_name,
      phone: user.phone || '',
      is_active: user.is_active
    });
    setDialogOpen(true);
  };

  const handleSubmit = async () => {
    try {
      const url = editingUser 
        ? getApiUrl(`/auth/users/${editingUser.id}`)
        : getApiUrl('/auth/register');
      
      const method = editingUser ? 'PUT' : 'POST';
      const body = editingUser 
        ? { ...formData, password: formData.password || undefined }
        : formData;

      const response = await fetch(url, {
        method,
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(body)
      });

      if (response.ok) {
        setDialogOpen(false);
        resetForm();
        loadUsers();
        setError('');
      } else {
        const errorData = await response.json();
        setError(errorData.detail || 'Errore nell\'operazione');
      }
    } catch (err) {
      setError('Errore di connessione');
    }
  };

  const handleDeleteUser = async (userId: number) => {
    if (!window.confirm('Sei sicuro di voler eliminare questo utente?')) return;

    try {
      const response = await fetch(getApiUrl(`/auth/users/${userId}`), {
        method: 'DELETE'
      });

      if (response.ok) {
        loadUsers();
        setError('');
      } else {
        setError('Errore nell\'eliminazione utente');
      }
    } catch (err) {
      setError('Errore di connessione');
    }
  };

  const getRoleIcon = (role: string) => {
    switch (role) {
      case 'admin': return <AdminPanelSettings />;
      case 'operator': return <DirectionsBoat />;
      case 'viewer': return <Visibility />;
      default: return <Person />;
    }
  };

  const getStatusIcon = (isActive: boolean) => {
    return isActive ? <CheckCircle color="success" /> : <Cancel color="error" />;
  };

  const formatDate = (dateString: string) => {
    if (!dateString) return 'Mai';
    return new Date(dateString).toLocaleString('it-IT');
  };

  if (loading) {
    return (
      <Box sx={{ p: 3, textAlign: 'center' }}>
        <Typography>Caricamento utenti...</Typography>
      </Box>
    );
  }

  return (
    <Box sx={{ p: 3 }}>
      <Box sx={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', mb: 3 }}>
        <Typography variant="h4" component="h1" sx={{ fontWeight: 'bold', color: '#1976d2' }}>
          Gestione Utenti
        </Typography>
        <Tooltip title="Aggiungi nuovo utente">
          <Fab
            color="primary"
            aria-label="add"
            onClick={openCreateDialog}
            sx={{ boxShadow: 3 }}
          >
            <AddIcon />
          </Fab>
        </Tooltip>
      </Box>

      {error && (
        <Alert severity="error" sx={{ mb: 2 }}>
          {error}
        </Alert>
      )}

      {/* Statistiche */}
      <Grid container spacing={2} sx={{ mb: 3 }}>
        <Grid item xs={12} sm={6} md={3}>
          <Card>
            <CardContent>
              <Typography color="textSecondary" gutterBottom>
                Totale Utenti
              </Typography>
              <Typography variant="h4">
                {users.length}
              </Typography>
            </CardContent>
          </Card>
        </Grid>
        <Grid item xs={12} sm={6} md={3}>
          <Card>
            <CardContent>
              <Typography color="textSecondary" gutterBottom>
                Attivi
              </Typography>
              <Typography variant="h4" color="success.main">
                {users.filter(u => u.is_active).length}
              </Typography>
            </CardContent>
          </Card>
        </Grid>
        <Grid item xs={12} sm={6} md={3}>
          <Card>
            <CardContent>
              <Typography color="textSecondary" gutterBottom>
                Amministratori
              </Typography>
              <Typography variant="h4" color="error.main">
                {users.filter(u => u.role === 'admin').length}
              </Typography>
            </CardContent>
          </Card>
        </Grid>
        <Grid item xs={12} sm={6} md={3}>
          <Card>
            <CardContent>
              <Typography color="textSecondary" gutterBottom>
                Operatori
              </Typography>
              <Typography variant="h4" color="primary.main">
                {users.filter(u => u.role === 'operator').length}
              </Typography>
            </CardContent>
          </Card>
        </Grid>
      </Grid>

      {/* Tabella utenti */}
      <Paper elevation={2}>
        <TableContainer>
          <Table>
            <TableHead>
              <TableRow sx={{ backgroundColor: '#f5f5f5' }}>
                <TableCell>Utente</TableCell>
                <TableCell>Ruolo</TableCell>
                <TableCell>Email</TableCell>
                <TableCell>Stato</TableCell>
                <TableCell>Ultimo Accesso</TableCell>
                <TableCell>Registrato</TableCell>
                <TableCell align="center">Azioni</TableCell>
              </TableRow>
            </TableHead>
            <TableBody>
              {users.map((user) => (
                <TableRow key={user.id} hover>
                  <TableCell>
                    <Box sx={{ display: 'flex', alignItems: 'center', gap: 1 }}>
                      <Avatar sx={{ 
                        bgcolor: AUTH_CONFIG.userTypes[user.role as keyof typeof AUTH_CONFIG.userTypes]?.color || '#666',
                        width: 32,
                        height: 32
                      }}>
                        {getRoleIcon(user.role)}
                      </Avatar>
                      <Box>
                        <Typography variant="subtitle2" fontWeight="bold">
                          {user.username}
                        </Typography>
                        <Typography variant="caption" color="textSecondary">
                          {user.full_name}
                        </Typography>
                      </Box>
                    </Box>
                  </TableCell>
                  <TableCell>
                    <Chip
                      label={AUTH_CONFIG.userTypes[user.role as keyof typeof AUTH_CONFIG.userTypes]?.name || user.role}
                      size="small"
                      color={user.role === 'admin' ? 'error' : user.role === 'operator' ? 'primary' : 'default'}
                      variant="outlined"
                    />
                  </TableCell>
                  <TableCell>
                    <Typography variant="body2">
                      {user.email}
                    </Typography>
                  </TableCell>
                  <TableCell>
                    <Box sx={{ display: 'flex', alignItems: 'center', gap: 1 }}>
                      {getStatusIcon(user.is_active)}
                      <Typography variant="body2">
                        {user.is_active ? 'Attivo' : 'Inattivo'}
                      </Typography>
                    </Box>
                  </TableCell>
                  <TableCell>
                    <Typography variant="body2" color="textSecondary">
                      {formatDate(user.last_login || '')}
                    </Typography>
                  </TableCell>
                  <TableCell>
                    <Typography variant="body2" color="textSecondary">
                      {formatDate(user.created_at)}
                    </Typography>
                  </TableCell>
                  <TableCell align="center">
                    <Box sx={{ display: 'flex', gap: 1, justifyContent: 'center' }}>
                      <Tooltip title="Modifica utente">
                        <IconButton
                          size="small"
                          onClick={() => openEditDialog(user)}
                          color="primary"
                        >
                          <EditIcon />
                        </IconButton>
                      </Tooltip>
                      <Tooltip title="Elimina utente">
                        <IconButton
                          size="small"
                          onClick={() => handleDeleteUser(user.id)}
                          color="error"
                          disabled={user.role === 'admin'}
                        >
                          <DeleteIcon />
                        </IconButton>
                      </Tooltip>
                    </Box>
                  </TableCell>
                </TableRow>
              ))}
            </TableBody>
          </Table>
        </TableContainer>
      </Paper>

      {/* Dialog per creazione/modifica */}
      <Dialog open={dialogOpen} onClose={() => setDialogOpen(false)} maxWidth="sm" fullWidth>
        <DialogTitle>
          {editingUser ? 'Modifica Utente' : 'Nuovo Utente'}
        </DialogTitle>
        <DialogContent>
          <Box sx={{ pt: 1 }}>
            <Grid container spacing={2}>
              <Grid item xs={12} sm={6}>
                <TextField
                  fullWidth
                  label="Username"
                  value={formData.username}
                  onChange={handleInputChange('username')}
                  margin="normal"
                  required
                />
              </Grid>
              <Grid item xs={12} sm={6}>
                <TextField
                  fullWidth
                  label="Email"
                  type="email"
                  value={formData.email}
                  onChange={handleInputChange('email')}
                  margin="normal"
                  required
                />
              </Grid>
              <Grid item xs={12}>
                <TextField
                  fullWidth
                  label="Nome Completo"
                  value={formData.full_name}
                  onChange={handleInputChange('full_name')}
                  margin="normal"
                  required
                />
              </Grid>
              <Grid item xs={12} sm={6}>
                <TextField
                  fullWidth
                  label="Password"
                  type="password"
                  value={formData.password}
                  onChange={handleInputChange('password')}
                  margin="normal"
                  required={!editingUser}
                  helperText={editingUser ? 'Lascia vuoto per non modificare' : ''}
                />
              </Grid>
              <Grid item xs={12} sm={6}>
                <TextField
                  fullWidth
                  label="Telefono"
                  value={formData.phone}
                  onChange={handleInputChange('phone')}
                  margin="normal"
                />
              </Grid>
              <Grid item xs={12} sm={6}>
                <FormControl fullWidth margin="normal">
                  <InputLabel>Ruolo</InputLabel>
                  <Select
                    value={formData.role}
                    onChange={handleInputChange('role')}
                    label="Ruolo"
                  >
                    {Object.entries(AUTH_CONFIG.userTypes).map(([key, type]) => (
                      <MenuItem key={key} value={key}>
                        <Box sx={{ display: 'flex', alignItems: 'center', gap: 1 }}>
                          {getRoleIcon(key)}
                          {type.name}
                        </Box>
                      </MenuItem>
                    ))}
                  </Select>
                </FormControl>
              </Grid>
              <Grid item xs={12} sm={6}>
                <FormControlLabel
                  control={
                    <Switch
                      checked={formData.is_active}
                      onChange={handleInputChange('is_active')}
                    />
                  }
                  label="Utente Attivo"
                  sx={{ mt: 2 }}
                />
              </Grid>
            </Grid>
          </Box>
        </DialogContent>
        <DialogActions>
          <Button onClick={() => setDialogOpen(false)}>
            Annulla
          </Button>
          <Button onClick={handleSubmit} variant="contained">
            {editingUser ? 'Salva Modifiche' : 'Crea Utente'}
          </Button>
        </DialogActions>
      </Dialog>
    </Box>
  );
};

export default AdminPage; 