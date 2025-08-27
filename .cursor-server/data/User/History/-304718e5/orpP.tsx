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
  IconButton,
  Button,
  Dialog,
  DialogTitle,
  DialogContent,
  DialogActions,
  TextField,
  FormControl,
  InputLabel,
  Select,
  MenuItem,
  Switch,
  FormControlLabel,
  Alert,
  Chip,
  Tooltip,
  CircularProgress,
} from '@mui/material';
import {
  Edit as EditIcon,
  Delete as DeleteIcon,
  Add as AddIcon,
  // Visibility as ViewIcon,
} from '@mui/icons-material';
import { getApiUrl, API_CONFIG } from '../../config/api';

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
    is_active: true,
  });

  // Carica la lista degli utenti
  const loadUsers = async () => {
    try {
      setLoading(true);
      const response = await fetch(getApiUrl(API_CONFIG.AUTH.USERS));
      if (response.ok) {
        const data = await response.json();
        setUsers(data);
      } else {
        setError('Errore nel caricamento degli utenti');
      }
    } catch (err) {
      setError('Errore di connessione');
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    loadUsers();
  }, []);

  // Gestione form
  const handleInputChange = (field: keyof UserFormData) => (
    e: React.ChangeEvent<HTMLInputElement | { value: unknown }>
  ) => {
    const value = e.target.value;
    setFormData(prev => ({
      ...prev,
      [field]: field === 'is_active' ? Boolean(value) : String(value),
    }));
  };

  // Handler specifico per Select
  const handleSelectChange = (field: keyof UserFormData) => (
    e: any
  ) => {
    const value = e.target.value;
    setFormData(prev => ({
      ...prev,
      [field]: String(value),
    }));
  };

  // Handler specifico per Switch
  const handleSwitchChange = (field: keyof UserFormData) => (
    e: React.ChangeEvent<HTMLInputElement>
  ) => {
    const value = e.target.checked;
    setFormData(prev => ({
      ...prev,
      [field]: Boolean(value),
    }));
  };

  // Apri dialog per modifica
  const handleEditUser = (user: User) => {
    setEditingUser(user);
    setFormData({
      username: user.username,
      email: user.email,
      password: '', // Non mostrare password esistente
      role: user.role,
      full_name: user.full_name,
      phone: user.phone || '',
      is_active: user.is_active,
    });
    setDialogOpen(true);
  };

  // Apri dialog per nuovo utente
  const handleAddUser = () => {
    setEditingUser(null);
    setFormData({
      username: '',
      email: '',
      password: '',
      role: 'user',
      full_name: '',
      phone: '',
      is_active: true,
    });
    setDialogOpen(true);
  };

  // Salva utente
  const handleSaveUser = async () => {
    try {
      if (editingUser) {
        // Aggiorna utente esistente
        const response = await fetch(getApiUrl(`${API_CONFIG.AUTH.USERS}/${editingUser.id}`), {
          method: 'PUT',
          headers: { 'Content-Type': 'application/json' },
          body: JSON.stringify({
            email: formData.email,
            role: formData.role,
            full_name: formData.full_name,
            phone: formData.phone,
            is_active: formData.is_active,
          }),
        });
        
        if (response.ok) {
          setDialogOpen(false);
          loadUsers();
        } else {
          setError('Errore nell\'aggiornamento dell\'utente');
        }
      } else {
        // Crea nuovo utente
        const response = await fetch(getApiUrl(API_CONFIG.AUTH.REGISTER), {
          method: 'POST',
          headers: { 'Content-Type': 'application/json' },
          body: JSON.stringify(formData),
        });
        
        if (response.ok) {
          setDialogOpen(false);
          loadUsers();
        } else {
          const errorData = await response.json();
          setError(errorData.detail || 'Errore nella creazione dell\'utente');
        }
      }
    } catch (err) {
      setError('Errore di connessione');
    }
  };

  // Elimina utente
  const handleDeleteUser = async (userId: number) => {
    if (!window.confirm('Sei sicuro di voler eliminare questo utente?')) {
      return;
    }

    try {
      const response = await fetch(getApiUrl(`${API_CONFIG.AUTH.USERS}/${userId}`), {
        method: 'DELETE',
      });
      
      if (response.ok) {
        loadUsers();
      } else {
        setError('Errore nell\'eliminazione dell\'utente');
      }
    } catch (err) {
      setError('Errore di connessione');
    }
  };

  // Formatta data
  const formatDate = (dateString: string) => {
    if (!dateString) return '-';
    return new Date(dateString).toLocaleString('it-IT');
  };

  // Colore per ruolo
  const getRoleColor = (role: string) => {
    switch (role) {
      case 'admin': return 'error';
      case 'operator': return 'warning';
      case 'visualizzatore': return 'info';
      default: return 'default';
    }
  };

  if (loading) {
    return (
      <Box display="flex" justifyContent="center" alignItems="center" minHeight="400px">
        <CircularProgress />
      </Box>
    );
  }

  return (
    <Box sx={{ p: 3 }}>
      <Box sx={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', mb: 3 }}>
        <Typography variant="h4" component="h1" sx={{ fontWeight: 'bold', color: '#1976d2' }}>
          Gestione Utenti
        </Typography>
        <Button
          variant="contained"
          startIcon={<AddIcon />}
          onClick={handleAddUser}
          sx={{ px: 3 }}
        >
          Nuovo Utente
        </Button>
      </Box>

      {error && (
        <Alert severity="error" sx={{ mb: 2 }} onClose={() => setError('')}>
          {error}
        </Alert>
      )}

      <Paper sx={{ width: '100%', overflow: 'hidden' }}>
        <TableContainer>
          <Table stickyHeader>
            <TableHead>
              <TableRow>
                <TableCell>ID</TableCell>
                <TableCell>Username</TableCell>
                <TableCell>Email</TableCell>
                <TableCell>Nome Completo</TableCell>
                <TableCell>Ruolo</TableCell>
                <TableCell>Stato</TableCell>
                <TableCell>Creato il</TableCell>
                <TableCell>Ultimo Accesso</TableCell>
                <TableCell>Azioni</TableCell>
              </TableRow>
            </TableHead>
            <TableBody>
              {users.map((user) => (
                <TableRow key={user.id} hover>
                  <TableCell>{user.id}</TableCell>
                  <TableCell>{user.username}</TableCell>
                  <TableCell>{user.email}</TableCell>
                  <TableCell>{user.full_name}</TableCell>
                  <TableCell>
                    <Chip
                      label={user.role}
                      color={getRoleColor(user.role) as any}
                      size="small"
                    />
                  </TableCell>
                  <TableCell>
                    <Chip
                      label={user.is_active ? 'Attivo' : 'Disattivato'}
                      color={user.is_active ? 'success' : 'default'}
                      size="small"
                    />
                  </TableCell>
                  <TableCell>{formatDate(user.created_at)}</TableCell>
                  <TableCell>{formatDate(user.last_login || '')}</TableCell>
                  <TableCell>
                    <Box sx={{ display: 'flex', gap: 1 }}>
                      <Tooltip title="Modifica">
                        <IconButton
                          size="small"
                          onClick={() => handleEditUser(user)}
                          color="primary"
                        >
                          <EditIcon />
                        </IconButton>
                      </Tooltip>
                      <Tooltip title="Elimina">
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

      {/* Dialog per modifica/creazione utente */}
      <Dialog open={dialogOpen} onClose={() => setDialogOpen(false)} maxWidth="md" fullWidth>
        <DialogTitle>
          {editingUser ? 'Modifica Utente' : 'Nuovo Utente'}
        </DialogTitle>
        <DialogContent>
          <Box sx={{ display: 'flex', flexDirection: 'column', gap: 2, pt: 1 }}>
            <Box sx={{ display: 'flex', gap: 2 }}>
              <TextField
                fullWidth
                label="Username"
                value={formData.username}
                onChange={handleInputChange('username')}
                disabled={!!editingUser} // Non modificabile per utenti esistenti
              />
              <TextField
                fullWidth
                label="Email"
                type="email"
                value={formData.email}
                onChange={handleInputChange('email')}
              />
            </Box>
            
            {!editingUser && (
              <TextField
                fullWidth
                label="Password"
                type="password"
                value={formData.password}
                onChange={handleInputChange('password')}
                required
              />
            )}
            
            <Box sx={{ display: 'flex', gap: 2 }}>
              <TextField
                fullWidth
                label="Nome Completo"
                value={formData.full_name}
                onChange={handleInputChange('full_name')}
              />
              <TextField
                fullWidth
                label="Telefono"
                value={formData.phone}
                onChange={handleInputChange('phone')}
              />
            </Box>
            
            <Box sx={{ display: 'flex', gap: 2 }}>
              <FormControl fullWidth>
                <InputLabel>Ruolo</InputLabel>
                <Select
                  value={formData.role}
                  label="Ruolo"
                  onChange={handleSelectChange('role')}
                >
                  <MenuItem value="user">Utente</MenuItem>
                  <MenuItem value="operator">Operatore</MenuItem>
                  <MenuItem value="visualizzatore">Visualizzatore</MenuItem>
                  <MenuItem value="admin">Amministratore</MenuItem>
                </Select>
              </FormControl>
              
              <FormControlLabel
                control={
                  <Switch
                    checked={formData.is_active}
                    onChange={handleSwitchChange('is_active')}
                  />
                }
                label="Utente Attivo"
                sx={{ minWidth: 150 }}
              />
            </Box>
          </Box>
        </DialogContent>
        <DialogActions>
          <Button onClick={() => setDialogOpen(false)}>Annulla</Button>
          <Button onClick={handleSaveUser} variant="contained">
            {editingUser ? 'Aggiorna' : 'Crea'}
          </Button>
        </DialogActions>
      </Dialog>
    </Box>
  );
};

export default AdminPage; 