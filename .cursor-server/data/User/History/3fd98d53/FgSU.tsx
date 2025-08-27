import React, { useState, useEffect } from 'react';
import { BrowserRouter as Router, Routes, Route, useNavigate, useParams, Navigate, useLocation } from 'react-router-dom';
import { Box, Button } from '@mui/material';
import { MqttProvider } from './shared/hooks/MqttProvider';
import { useBoas } from './shared/hooks/useBoas';
import { useTelemetry } from './shared/hooks/useTelemetry';
import { useAuth } from './shared/hooks/useAuth';
import type { Vehicle, RegattaField } from './shared/types';
import { FIELDS } from './features/regatta/RegattaFieldsPage';
import TopBar from './features/navigation/TopBar';
import SideMenu from './features/navigation/SideMenu';
import MapView from './features/map/MapView';
import BoePage from './features/boats/BoePage';
import BoaDetailPage from './features/boats/BoaDetailPage';
import RegattaFieldsPage from './features/regatta/RegattaFieldsPage';
import RegattaFieldDetailPage from './features/regatta/RegattaFieldDetailPage';
import EditRegattaFieldPage from './features/regatta/EditRegattaFieldPage';
import WorldMapWithBoats from './features/map/WorldMapWithBoats';
import LoginPage from './features/auth/LoginPage';
import RegisterPage from './features/auth/RegisterPage';
import AdminPage from './features/admin/AdminPage';
import ProtectedRoute from './shared/components/ProtectedRoute';
import AdminRoute from './shared/components/AdminRoute';

const drawerWidth = 220;

function AppContent() {
  const { telemetry } = useTelemetry();
  const { isAuthenticated, user, loading, login, logout, register } = useAuth();
  const [menuOpen, setMenuOpen] = useState(false);
  const [loginError, setLoginError] = useState<string>('');
  const [loginLoading, setLoginLoading] = useState(false);
  const [registerError, setRegisterError] = useState<string>('');
  const [registerLoading, setRegisterLoading] = useState(false);
  const [mapSelectedVehicleId, setMapSelectedVehicleId] = useState<string | null>(null);
  const location = useLocation();
  const navigate = useNavigate();
  // Leggi id veicolo e campo dalla route
  const { id: vehicleId } = useParams<'id'>();
  const { id: fieldId } = useParams<'id'>();
  // selectedVehicleId e selectedField sono ora sincronizzati con la route
  // Per la mappa principale (/), usa lo stato locale, altrimenti usa la route
  const selectedVehicleId = location.pathname.startsWith('/boe/') 
    ? vehicleId || null 
    : location.pathname === '/' 
      ? mapSelectedVehicleId 
      : null;
  const selectedFieldId = location.pathname.startsWith('/campo/') ? fieldId || null : null;
  // --- useBoas centralizza tutta la logica boe ---
  const {
    vehicles,
    scannedIps,
    scanning,
    handleScan,
    handleConnectBoa,
    connectingIps,
    connectError,
    handleCloseConnectError,
    autoRetry,
    setAutoRetry,
    handleRemoveBoa,
    disconnectedSince,
    onlineCount,
  } = useBoas(telemetry);
  // --- fine useBoas ---
  // Memoizza selectedVehicle
  const selectedVehicle = React.useMemo(() => vehicles.find(v => v.id === selectedVehicleId) || null, [vehicles, selectedVehicleId]);
  // Stato per il campo confermato
  const [confirmedField, setConfirmedField] = useState<{ campoBoe: { lat: number; lon: number }[]; giuria: { lat: number; lon: number } | null } | null>(null);
  const [giuriaPosition, setGiuriaPosition] = useState<{ lat: number; lon: number } | null>(null);
  const [assignments, setAssignments] = useState<{ [slotId: string]: Vehicle | null }>(() => ({ boa1: null, boa2: null, boa3: null, pin: null, giuria: null }));

          useEffect(() => {
          if (
            location.pathname === '/' ||
            location.pathname.startsWith('/campi') ||
            location.pathname.startsWith('/boe')
          ) {
            setGiuriaPosition(null);
            setAssignments({ boa1: null, boa2: null, boa3: null, pin: null, giuria: null });
          }
          // Reset selezione mappa quando cambia la route
          setMapSelectedVehicleId(null);
          setMenuOpen(false);
        }, [location.pathname]);

  // --- Route helpers ---
  function handleSelectVehicle(id: string) {
    navigate(`/boe/${id}`);
  }
  function handleBackToBoe() {
    navigate('/boe');
  }
  function handleSelectField(field: RegattaField) {
    navigate(`/campo/${field.id}`);
  }
  function handleBackToCampi() {
    setGiuriaPosition(null);
    setAssignments({ boa1: null, boa2: null, boa3: null, pin: null, giuria: null });
    navigate('/campi');
  }
  
  function handleOpenEditField() {
    // Inizializza le assegnazioni dal campo confermato
    if (confirmedField) {
      const newAssignments: { [slotId: string]: Vehicle | null } = { boa1: null, boa2: null, boa3: null, pin: null, giuria: null };
      
      // Trova la barca giuria più vicina alla posizione confermata
      if (confirmedField.giuria) {
        const closestGiuria = vehicles.find(v => {
          const distance = Math.sqrt(
            Math.pow(v.lat - confirmedField.giuria!.lat, 2) + 
            Math.pow(v.lon - confirmedField.giuria!.lon, 2)
          );
          return distance < 0.001; // Se è molto vicina
        });
        if (closestGiuria) {
          newAssignments.giuria = closestGiuria;
        }
      }
      
      setAssignments(newAssignments);
      setGiuriaPosition(confirmedField.giuria);
    }
    navigate('/modifica-campo');
  }

  // --- Auth handlers ---
  const handleLogin = async (username: string, password: string) => {
    setLoginLoading(true);
    setLoginError('');
    
    const result = await login(username, password);
    
    if (result.success) {
      navigate('/');
    } else {
      setLoginError(result.error || 'Errore di accesso');
    }
    
    setLoginLoading(false);
  };

  const handleLogout = () => {
    logout();
    navigate('/login');
  };

  const handleRegister = async (userData: any) => {
    setRegisterLoading(true);
    setRegisterError('');
    
    const result = await register(userData);
    
    if (result.success) {
      navigate('/login');
    } else {
      setRegisterError(result.error || 'Errore di registrazione');
    }
    
    setRegisterLoading(false);
  };

  const handleGoToRegister = () => {
    navigate('/register');
  };

  const handleGoToLogin = () => {
    navigate('/login');
  };

  return (
    <Box sx={{ 
      height: '100vh', 
      bgcolor: 'white',
      overflow: { xs: 'hidden', sm: 'auto' },
      position: { xs: 'fixed', sm: 'relative' },
      top: { xs: 0, sm: 'auto' },
      left: { xs: 0, sm: 'auto' },
      right: { xs: 0, sm: 'auto' },
      bottom: { xs: 0, sm: 'auto' },
      width: { xs: '100vw', sm: 'auto' }
    }}>
      <TopBar 
        boaCount={onlineCount} 
        onMenuClick={() => setMenuOpen((open) => !open)} 
        selectedVehicle={selectedVehicle}
        user={user}
        onLogout={handleLogout}
      />
      <SideMenu open={menuOpen} onClose={() => setMenuOpen(false)} />
      <Box
        sx={{
          pt: 8,
          height: 'calc(100vh - 64px)',
          width: '100vw',
          position: 'relative',
          transition: 'margin-left 0.3s cubic-bezier(0.4, 0, 0.2, 1)',
          marginLeft: menuOpen ? `${drawerWidth}px` : 0,
          overflow: { xs: 'hidden', sm: 'auto' },
          maxHeight: { xs: '100vh', sm: 'none' }
        }}
      >
        <Routes>
          <Route path="/login" element={
            <LoginPage 
              onLogin={handleLogin}
              onGoToRegister={handleGoToRegister}
              error={loginError}
              loading={loginLoading}
            />
          } />
          <Route path="/register" element={
            <RegisterPage 
              onRegister={handleRegister}
              onGoToLogin={handleGoToLogin}
              error={registerError}
              loading={registerLoading}
            />
          } />
          <Route path="/" element={
            <ProtectedRoute isAuthenticated={isAuthenticated} loading={loading}>
              <MapView
                vehicles={vehicles}
                initialZoom={16}
                selectedVehicleId={selectedVehicleId}
                setSelectedVehicleId={setMapSelectedVehicleId}
                onOpenRegattaFields={() => navigate('/campi')}
                confirmedField={confirmedField}
                onUpdateConfirmedField={setConfirmedField}
                onOpenEditField={handleOpenEditField}
                user={user}
              />
            </ProtectedRoute>
          } />
          <Route path="/mappa" element={
            <ProtectedRoute isAuthenticated={isAuthenticated} loading={loading}>
              <Navigate to="/" replace />
            </ProtectedRoute>
          } />
          <Route path="/boe" element={
            <ProtectedRoute isAuthenticated={isAuthenticated} loading={loading}>
              <BoePage
                vehicles={vehicles}
                onSelect={handleSelectVehicle}
                scannedIps={scannedIps}
                onScan={handleScan}
                scanning={scanning}
                onConnectBoa={handleConnectBoa}
                connectingIps={connectingIps}
                connectError={connectError}
                onCloseError={handleCloseConnectError}
                autoRetry={autoRetry}
                setAutoRetry={setAutoRetry}
                disconnectedSince={disconnectedSince}
              />
            </ProtectedRoute>
          } />
          <Route path="/boe/:id" element={
            <ProtectedRoute isAuthenticated={isAuthenticated} loading={loading}>
              <BoaDetailPageWrapper vehicles={vehicles} onBack={handleBackToBoe} onRemove={handleRemoveBoa} />
            </ProtectedRoute>
          } />
          <Route path="/campi" element={
            <ProtectedRoute isAuthenticated={isAuthenticated} loading={loading}>
              <RegattaFieldsPage onSelect={handleSelectField} />
            </ProtectedRoute>
          } />
          <Route path="/campo/:id" element={
            <ProtectedRoute isAuthenticated={isAuthenticated} loading={loading}>
              <RegattaFieldDetailPageWrapper
                vehicles={vehicles}
                onBack={handleBackToCampi}
                giuriaPosition={giuriaPosition}
                setGiuriaPosition={setGiuriaPosition}
                assignments={assignments}
                setAssignments={setAssignments}
                setConfirmedField={setConfirmedField}
                navigate={navigate}
              />
            </ProtectedRoute>
          } />
          <Route path="/modifica-campo" element={
            <ProtectedRoute isAuthenticated={isAuthenticated} loading={loading}>
              <EditRegattaFieldPageWrapper
                confirmedField={confirmedField!}
                onBack={() => navigate('/')}
                vehicles={vehicles}
                giuriaPosition={giuriaPosition}
                setGiuriaPosition={setGiuriaPosition}
                assignments={assignments}
                setAssignments={setAssignments}
                setConfirmedField={setConfirmedField}
                navigate={navigate}
              />
            </ProtectedRoute>
          } />
          <Route path="/admin" element={
            <AdminRoute>
              <AdminPage />
            </AdminRoute>
          } />
          <Route path="/giuria-map" element={
            <ProtectedRoute isAuthenticated={isAuthenticated} loading={loading}>
              <Box sx={{ width: '100vw', height: '100vh', p: 0, m: 0, bgcolor: '#e3eafc', position: 'fixed', top: 0, left: 0, zIndex: 2000 }}>
                <Button onClick={() => navigate(-1)} variant="outlined" size="small" sx={{ position: 'absolute', top: 16, left: 16, zIndex: 10, fontWeight: 500, fontSize: 15, px: 1.5, py: 0.5, minWidth: 0, boxShadow: 1, background: 'white' }}>Indietro</Button>
                <WorldMapWithBoats
                  vehicles={vehicles.filter((v): v is Vehicle => Boolean(v) && typeof v === 'object' && v.isonline === true)}
                  onSelectPosition={pos => { setGiuriaPosition(pos); navigate(-1); }}
                />
              </Box>
            </ProtectedRoute>
          } />
          <Route path="*" element={
            <ProtectedRoute isAuthenticated={isAuthenticated} loading={loading}>
              <Box p={4}><h2>404 - Pagina non trovata</h2></Box>
            </ProtectedRoute>
          } />
        </Routes>
      </Box>
    </Box>
  );
}

// Wrapper per BoaDetailPage per leggere l'id dalla route
function BoaDetailPageWrapper({ vehicles, onBack, onRemove }: { vehicles: Vehicle[]; onBack: () => void; onRemove: (ip: string, port: number) => void }) {
  const { id } = useParams();
  const vehicle = vehicles.find(v => v.id === id) || null;
  if (!vehicle) return <Box p={3}>Boa non trovata</Box>;
  return <BoaDetailPage vehicle={vehicle} onBack={onBack} onRemove={onRemove} />;
}
// Wrapper per RegattaFieldDetailPage per leggere l'id dalla route
function RegattaFieldDetailPageWrapper({ vehicles, onBack, giuriaPosition, setGiuriaPosition, assignments, setAssignments, setConfirmedField, navigate }: {
  vehicles: Vehicle[];
  onBack: () => void;
  giuriaPosition: { lat: number; lon: number } | null;
  setGiuriaPosition: (pos: { lat: number; lon: number } | null) => void;
  assignments: { [slotId: string]: Vehicle | null };
  setAssignments: (fn: (prev: { [slotId: string]: Vehicle | null }) => { [slotId: string]: Vehicle | null }) => void;
  setConfirmedField: (field: { campoBoe: any[], giuria: { lat: number, lon: number } | null } | null) => void;
  navigate: any;
}) {
  const { id } = useParams();
  const selectedField = FIELDS.find(f => f.id === id) || null;
  if (!selectedField) return <Box p={3}>Campo non trovato</Box>;
  return <RegattaFieldDetailPage
    field={selectedField}
    onBack={onBack}
    onlineBoats={vehicles.filter((v): v is Vehicle => Boolean(v) && typeof v === 'object' && v.isonline === true)}
    onChooseGiuriaPosition={() => navigate('/giuria-map')}
    giuriaPosition={giuriaPosition}
    assignments={assignments}
    setAssignments={setAssignments}
    setPage={() => navigate('/')}
    setConfirmedField={setConfirmedField}
  />;
}

// Wrapper per EditRegattaFieldPage
function EditRegattaFieldPageWrapper({ confirmedField, onBack, vehicles, giuriaPosition, setGiuriaPosition, assignments, setAssignments, setConfirmedField, navigate }: {
  confirmedField: { campoBoe: { lat: number; lon: number }[]; giuria: { lat: number; lon: number } | null };
  onBack: () => void;
  vehicles: Vehicle[];
  giuriaPosition: { lat: number; lon: number } | null;
  setGiuriaPosition: (pos: { lat: number; lon: number } | null) => void;
  assignments: { [slotId: string]: Vehicle | null };
  setAssignments: (fn: (prev: { [slotId: string]: Vehicle | null }) => { [slotId: string]: Vehicle | null }) => void;
  setConfirmedField: (field: { campoBoe: any[], giuria: { lat: number, lon: number } | null } | null) => void;
  navigate: any;
}) {
  return <EditRegattaFieldPage
    confirmedField={confirmedField}
    onBack={onBack}
    onlineBoats={vehicles.filter((v): v is Vehicle => Boolean(v) && typeof v === 'object' && v.isonline === true)}
    onChooseGiuriaPosition={() => navigate('/giuria-map')}
    giuriaPosition={giuriaPosition}
    assignments={assignments}
    setAssignments={setAssignments}
    setPage={() => navigate('/')}
    setConfirmedField={setConfirmedField}
  />;
}

function App() {
  return (
    <MqttProvider>
      <Router>
      <AppContent />
      </Router>
    </MqttProvider>
  );
}

export default App;
