import React, { useEffect, useState, useRef } from 'react';
// import { getApiUrl, API_CONFIG } from '../../config/api';
import { Box, Typography, Card, CardMedia, CardContent, Button, Paper, IconButton, TextField, FormControlLabel, Switch } from '@mui/material';
import ArrowBackIcon from '@mui/icons-material/ArrowBack';
import CloseIcon from '@mui/icons-material/Close';
import type { Vehicle, RegattaField } from '../../shared/types';
import MapView from '../map/MapView';
import { Dialog, DialogTitle, DialogContent, DialogActions, CircularProgress, IconButton as MuiIconButton } from '@mui/material';
import WarningAmberRoundedIcon from '@mui/icons-material/WarningAmberRounded';
import { parseIpPort } from '../../utils';

const DEFAULT_SLOTS = [
  { id: 'boa1', label: 'Boa 1' },
  { id: 'boa2', label: 'Boa 2' },
  { id: 'boa3', label: 'Boa 3' },
  { id: 'pin', label: 'Pin' },
  { id: 'giuria', label: 'Barca giuria' },
];

type SlotAssignments = { [slotId: string]: Vehicle | null };

export default function EditRegattaFieldPage({ 
  confirmedField, 
  onBack, 
  onlineBoats, 
  onChooseGiuriaPosition, 
  giuriaPosition, 
  assignments, 
  setAssignments, 
  setPage, 
  setConfirmedField 
}: {
  confirmedField: { campoBoe: { lat: number; lon: number }[]; giuria: { lat: number; lon: number } | null },
  onBack: () => void,
  onlineBoats: Vehicle[],
  onChooseGiuriaPosition: () => void,
  giuriaPosition?: { lat: number, lon: number } | null,
  assignments: { [slotId: string]: Vehicle | null },
  setAssignments: (fn: (prev: { [slotId: string]: Vehicle | null }) => { [slotId: string]: Vehicle | null }) => void,
  setPage: (p: string) => void,
  setConfirmedField: (field: { campoBoe: any[], giuria: { lat: number, lon: number } | null } | null) => void
}) {
  // Blocca lo scroll della pagina quando il componente è montato
  useEffect(() => {
    const original = document.body.style.overflow;
    document.body.style.overflow = 'hidden';
    return () => { document.body.style.overflow = original; };
  }, []);

  // Stato per la direzione del vento
  const [windDirection, setWindDirection] = useState<number | ''>('');

  // Stato per il wizard a step (solo per custom)
  const [currentStep, setCurrentStep] = useState(1); // 1=Giuria, 2=Vento, 3=Boe

  // Stato per il numero di boe rosse
  const [buoyCount, setBuoyCount] = useState(confirmedField.campoBoe.length);

  // Stato per la modalità debug
  const [debugMode, setDebugMode] = useState(false);

  // Funzioni di validazione per ogni step
  const isStep1Valid = !!giuriaPosition; // Step 1: Giuria posizionata
  const isStep2Valid = windDirection !== '' && windDirection >= 0 && windDirection <= 360; // Step 2: Vento impostato
  const isStep3Valid = buoyCount > 0; // Step 3: Almeno una boa aggiunta

  // Calcola le boe disponibili (non assegnate)
  const assignedIds = Object.values(assignments).filter(Boolean).map(b => b!.id);
  const availableBoats = onlineBoats.filter(b => !assignedIds.includes(b.id));

  // Calcola le linee di assegnamento per le boe assegnate
  const assignmentLines = React.useMemo(() => {
    const lines: { from: { lat: number; lon: number }, toIndex: number }[] = [];
    
    // Per ogni slot assegnato, crea una linea dalla boa fisica alla posizione virtuale
    Object.entries(assignments).forEach(([slotId, assignedBoa]) => {
      if (assignedBoa && slotId !== 'giuria') {
        // Trova l'indice della posizione virtuale corrispondente
        let toIndex = -1;
        
        // Per campi custom, l'indice è basato sul numero della boa
        const match = slotId.match(/custom_boa(\d+)/);
        if (match) {
          toIndex = parseInt(match[1]) - 1; // Converti in indice 0-based
        }
        
        if (toIndex >= 0) {
          lines.push({
            from: { lat: assignedBoa.lat, lon: assignedBoa.lon },
            toIndex: toIndex
          });
        }
      }
    });
    
    return lines;
  }, [assignments, onlineBoats]);

  // Drag & drop handlers
  const handleDragStart = (e: React.DragEvent, boa: Vehicle) => {
    e.dataTransfer.setData('application/boa', JSON.stringify(boa));
  };

  const handleDragOver = (e: React.DragEvent) => {
    e.preventDefault();
  };

  const handleDrop = (e: React.DragEvent, slotId: string) => {
    e.preventDefault();
    const boaData = e.dataTransfer.getData('application/boa');
    if (boaData) {
      const boa = JSON.parse(boaData);
      setAssignments(prev => ({ ...prev, [slotId]: boa }));
    }
  };

  const handleRemoveAssignment = (slotId: string) => {
    setAssignments(prev => ({ ...prev, [slotId]: null }));
  };

  // Stato per il dialog di conferma
  const [confirmOpen, setConfirmOpen] = useState(false);
  const [holdActive, setHoldActive] = useState(false);
  const [holdProgress, setHoldProgress] = useState(0);
  const holdInterval = useRef<NodeJS.Timeout | null>(null);

  // Funzione per confermare il campo
  function confirmField() {
    if (mapViewRef.current?.getCampoBoe && setConfirmedField) {
      setConfirmedField({ campoBoe: mapViewRef.current.getCampoBoe(), giuria: giuriaPosition || null });
    }
    setTimeout(() => setPage('mappa'), 600);
  }

  // Handler per il pulsante di conferma con hold
  function startHold() {
    setHoldActive(true);
    setHoldProgress(0);
    let progress = 0;
    holdInterval.current = setInterval(() => {
      progress += 100 / 30; // 3 secondi, 30 step
      setHoldProgress(progress);
      if (progress >= 100) {
        clearInterval(holdInterval.current!);
        setHoldProgress(100);
        // Conferma solo se il bottone è ancora attivo (premuto)
        if (holdActive) {
          setHoldActive(false);
          setTimeout(() => {
            confirmField();
          }, 500);
        }
      }
    }, 100);
  }

  function stopHold() {
    setHoldActive(false);
    setHoldProgress(0);
    if (holdInterval.current) clearInterval(holdInterval.current);
  }

  function handleMouseDown() {
    startHold();
  }

  function handleMouseUp() {
    if (holdProgress < 100) stopHold();
  }

  function handleMouseLeave() {
    stopHold();
  }

  function handleTouchStart() {
    startHold();
  }

  function handleTouchEnd() {
    if (holdProgress < 100) stopHold();
  }

  const mapViewRef = useRef<any>(null);

  return (
    <Box sx={{ width: '100vw', height: '100vh', p: 0, m: 0, overflow: 'hidden', position: 'relative', bgcolor: '#f5f5f5' }}>
      {/* Pulsante indietro snello, sopra le colonne */}
      <Box sx={{ position: 'absolute', top: 8, left: 0, width: '100vw', display: 'flex', justifyContent: 'flex-start', zIndex: 20, pointerEvents: 'none' }}>
        <Button onClick={onBack} variant="outlined" size="small" startIcon={<ArrowBackIcon />} sx={{ ml: 1, fontWeight: 500, fontSize: 15, px: 1, py: 0.5, minWidth: 0, pointerEvents: 'auto', boxShadow: 1, background: 'white' }}>
          Indietro
        </Button>
      </Box>
      {/* Tre colonne sotto il pulsante */}
      <Box sx={{ display: 'flex', height: '100vh', width: '100vw', overflow: 'hidden' }}>
        <React.Fragment>
          {/* Colonna sinistra: boe online */}
          <Box sx={{ width: { xs: '28vw', sm: 260 }, minWidth: 120, maxWidth: 320, bgcolor: 'white', p: 2, pb: 4, boxShadow: 4, overflow: 'auto', display: 'flex', flexDirection: 'column', gap: 2, height: '100vh' }}>
            <Typography variant="h6" sx={{ mb: 2, textAlign: 'center' }}>Boe online</Typography>
            {availableBoats.length === 0 && (
              <Typography variant="body1" color="text.secondary">Nessuna boa disponibile</Typography>
            )}
            {availableBoats.map(boa => (
              <Card key={boa.id} sx={{ display: 'flex', alignItems: 'center', mb: 1, boxShadow: 2, cursor: 'grab' }} draggable onDragStart={e => handleDragStart(e, boa)}>
                <CardMedia
                  component="img"
                  image={'/boe/boadefault.png'}
                  alt={boa.id}
                  sx={{ width: 48, height: 48, objectFit: 'cover', borderRadius: 2, m: 1 }}
                />
                <CardContent sx={{ flex: 1, p: 1 }}>
                  <Typography variant="subtitle2" sx={{ fontWeight: 600 }}>{boa.id}</Typography>
                  <Typography variant="body2" color="text.secondary">Lat: {boa.lat.toFixed(5)}, Lon: {boa.lon.toFixed(5)}</Typography>
                </CardContent>
              </Card>
            ))}
          </Box>
          {/* Colonna centrale: mappa live */}
          <Box sx={{ flex: 1, minWidth: 0, display: 'flex', alignItems: 'flex-start', justifyContent: 'center', bgcolor: '#e3eafc', overflow: 'hidden', height: 'calc(100vh - 64px)' }}>
            {giuriaPosition ? (
              <MapView
                ref={mapViewRef}
                vehicles={onlineBoats}
                centerOn={[giuriaPosition.lat, giuriaPosition.lon]}
                initialZoom={16}
                selectedVehicleId={assignments['giuria']?.id || null}
                setSelectedVehicleId={() => {}}
                giuriaPos={giuriaPosition}
                onBuoyCountChange={setBuoyCount}
                initialBuoyCount={buoyCount}
                windDirection={windDirection}
                assignmentLines={assignmentLines}
              />
            ) : (
              <Box sx={{ display: 'flex', alignItems: 'center', justifyContent: 'center', height: '100%', flexDirection: 'column', gap: 2 }}>
                <Typography variant="h5" color="text.secondary">Seleziona la posizione della giuria</Typography>
                <Button variant="contained" onClick={onChooseGiuriaPosition}>
                  Scegli posizione giuria
                </Button>
              </Box>
            )}
          </Box>
          {/* Colonna destra: slot drag & drop */}
          <Box 
            sx={{ width: { xs: '28vw', sm: 260 }, minWidth: 120, maxWidth: 320, bgcolor: 'white', boxShadow: 4, display: 'flex', flexDirection: 'column', height: '100vh' }}
            onDragOver={handleDragOver}
            onDrop={e => {
              // Se una boa viene droppata fuori dagli slot, la deseleziona
              const sourceSlotId = e.dataTransfer.getData('application/source-slot');
              if (sourceSlotId) {
                handleRemoveAssignment(sourceSlotId);
              }
            }}
          >
            <Box sx={{ p: 2, borderBottom: 1, borderColor: 'divider' }}>
              <Typography variant="h6" sx={{ textAlign: 'center', mb: 2 }}>Assegnazioni</Typography>
              
              {/* Step 1: Giuria */}
              <Box sx={{ mb: 3 }}>
                <Typography variant="subtitle2" sx={{ mb: 1, fontWeight: 600, color: isStep1Valid ? 'success.main' : 'text.secondary' }}>
                  Step 1: Posizione Giuria {isStep1Valid ? '✅' : '⏳'}
                </Typography>
                <Card 
                  sx={{ 
                    p: 2, 
                    border: 2, 
                    borderColor: isStep1Valid ? 'success.main' : 'grey.300',
                    bgcolor: isStep1Valid ? 'success.50' : 'grey.50',
                    cursor: 'pointer',
                    '&:hover': { bgcolor: isStep1Valid ? 'success.100' : 'grey.100' }
                  }}
                  onClick={onChooseGiuriaPosition}
                >
                  {assignments.giuria ? (
                    <Box sx={{ display: 'flex', alignItems: 'center', gap: 1 }}>
                      <CardMedia
                        component="img"
                        image={'/boe/boadefault.png'}
                        alt={assignments.giuria.id}
                        sx={{ width: 32, height: 32, borderRadius: 1 }}
                      />
                      <Box sx={{ flex: 1 }}>
                        <Typography variant="body2" sx={{ fontWeight: 600 }}>{assignments.giuria.id}</Typography>
                        <Typography variant="caption" color="text.secondary">
                          Lat: {assignments.giuria.lat.toFixed(5)}, Lon: {assignments.giuria.lon.toFixed(5)}
                        </Typography>
                      </Box>
                      <IconButton size="small" onClick={(e) => { e.stopPropagation(); handleRemoveAssignment('giuria'); }}>
                        <CloseIcon fontSize="small" />
                      </IconButton>
                    </Box>
                  ) : (
                    <Typography variant="body2" color="text.secondary" sx={{ textAlign: 'center' }}>
                      Clicca per selezionare la barca giuria
                    </Typography>
                  )}
                </Card>
              </Box>

              {/* Step 2: Direzione vento */}
              <Box sx={{ mb: 3 }}>
                <Typography variant="subtitle2" sx={{ mb: 1, fontWeight: 600, color: isStep2Valid ? 'success.main' : 'text.secondary' }}>
                  Step 2: Direzione Vento {isStep2Valid ? '✅' : '⏳'}
                </Typography>
                <TextField
                  type="number"
                  label="Direzione vento (gradi)"
                  value={windDirection}
                  onChange={(e) => setWindDirection(e.target.value === '' ? '' : Number(e.target.value))}
                  inputProps={{ min: 0, max: 360, step: 1 }}
                  fullWidth
                  size="small"
                  sx={{ mb: 1 }}
                />
                <Typography variant="caption" color="text.secondary">
                  Inserisci la direzione del vento in gradi (0-360)
                </Typography>
              </Box>

              {/* Step 3: Boe del campo */}
              <Box sx={{ mb: 3 }}>
                <Typography variant="subtitle2" sx={{ mb: 1, fontWeight: 600, color: isStep3Valid ? 'success.main' : 'text.secondary' }}>
                  Step 3: Boe del Campo {isStep3Valid ? '✅' : '⏳'}
                </Typography>
                <Typography variant="body2" color="text.secondary" sx={{ mb: 1 }}>
                  Numero boe: {buoyCount}
                </Typography>
                {Array.from({ length: buoyCount }, (_, i) => {
                  const slotId = `custom_boa${i + 1}`;
                  const assignedBoa = assignments[slotId];
                  return (
                    <Card 
                      key={slotId}
                      sx={{ 
                        p: 1, 
                        mb: 1, 
                        border: 2, 
                        borderColor: assignedBoa ? 'success.main' : 'grey.300',
                        bgcolor: assignedBoa ? 'success.50' : 'grey.50',
                        minHeight: 60,
                        display: 'flex',
                        alignItems: 'center',
                        justifyContent: 'center'
                      }}
                      onDragOver={handleDragOver}
                      onDrop={(e) => handleDrop(e, slotId)}
                    >
                      {assignedBoa ? (
                        <Box sx={{ display: 'flex', alignItems: 'center', gap: 1, width: '100%' }}>
                          <CardMedia
                            component="img"
                            image={'/boe/boadefault.png'}
                            alt={assignedBoa.id}
                            sx={{ width: 32, height: 32, borderRadius: 1 }}
                          />
                          <Box sx={{ flex: 1 }}>
                            <Typography variant="body2" sx={{ fontWeight: 600 }}>{assignedBoa.id}</Typography>
                            <Typography variant="caption" color="text.secondary">
                              Lat: {assignedBoa.lat.toFixed(5)}, Lon: {assignedBoa.lon.toFixed(5)}
                            </Typography>
                          </Box>
                          <IconButton size="small" onClick={() => handleRemoveAssignment(slotId)}>
                            <CloseIcon fontSize="small" />
                          </IconButton>
                        </Box>
                      ) : (
                        <Typography variant="body2" color="text.secondary" sx={{ textAlign: 'center' }}>
                          Trascina una boa qui per Boa {i + 1}
                        </Typography>
                      )}
                    </Card>
                  );
                })}
              </Box>
            </Box>
          </Box>
        </React.Fragment>
      </Box>

      {/* Pulsante conferma fisso in basso */}
      <Box sx={{ 
        position: 'fixed', 
        bottom: 24, 
        left: '50%', 
        transform: 'translateX(-50%)', 
        zIndex: 1000 
      }}>
        <Button
          variant="contained"
          size="large"
          onClick={() => setConfirmOpen(true)}
          disabled={!isStep1Valid || !isStep2Valid || !isStep3Valid}
          sx={{ 
            px: 4, 
            py: 1.5, 
            fontSize: 18, 
            fontWeight: 700,
            borderRadius: 3,
            boxShadow: 4
          }}
        >
          Conferma Modifiche
        </Button>
      </Box>

      {/* Dialog di conferma */}
      <Dialog open={confirmOpen} onClose={() => setConfirmOpen(false)} maxWidth="sm" fullWidth>
        <Box sx={{ p: 4, textAlign: 'center' }}>
          <DialogTitle sx={{ 
            fontSize: 28, 
            fontWeight: 700, 
            color: '#1565c0', 
            mb: 2, 
            display: 'flex', 
            alignItems: 'center', 
            justifyContent: 'center', 
            gap: 2,
            p: 0
          }}>
            <WarningAmberRoundedIcon sx={{ color: '#ff9800', fontSize: 32 }} />
            Conferma Modifiche Campo
          </DialogTitle>
          <DialogContent sx={{ textAlign: 'center', fontSize: 18, lineHeight: 1.6, color: '#444', p: 0, mb: 3 }}>
            <span style={{ color: '#1565c0', fontWeight: 700 }}>
              Stai per confermare le modifiche al campo di regata.
            </span><br />
            <span style={{ color: '#666', fontSize: 16 }}>
              Questa azione aggiornerà il campo confermato con le nuove impostazioni.
            </span>
          </DialogContent>
          
          {/* Switch modalità debug */}
          <Box sx={{ mb: 3, display: 'flex', alignItems: 'center', justifyContent: 'center' }}>
            <FormControlLabel
              control={
                <Switch
                  checked={debugMode}
                  onChange={(e) => setDebugMode(e.target.checked)}
                  color="warning"
                />
              }
              label={
                <Box sx={{ display: 'flex', alignItems: 'center', gap: 1 }}>
                  <Box sx={{ fontSize: 16 }}>🐛</Box>
                  <Typography variant="body2" sx={{ fontWeight: 600, color: debugMode ? '#f57c00' : '#666' }}>
                    Modalità Debug
                  </Typography>
                </Box>
              }
              sx={{ m: 0 }}
            />
            <Typography variant="caption" sx={{ 
              display: 'block', 
              mt: 1, 
              color: debugMode ? '#f57c00' : '#666',
              fontWeight: debugMode ? 600 : 400,
              textAlign: 'left'
            }}>
              {debugMode 
                ? '🟡 Campo applicato SENZA inviare comandi alle boe'
                : '🔴 Campo applicato E comandi inviati alle boe'
              }
            </Typography>
          </Box>
          
          <Box sx={{ mt: 2.5, display: 'flex', justifyContent: 'center', width: '100%' }}>
            <MuiIconButton
              sx={{
                width: 160, height: 56, borderRadius: 4,
                background: 'rgba(255,255,255,0.95)',
                border: '2.5px solid #43a047',
                boxShadow: holdActive ? '0 0 0 6px #b9f6ca55, 0 2px 16px #43a04755' : '0 2px 16px #bbb',
                color: '#43a047',
                fontSize: 28, fontWeight: 800,
                transition: 'box-shadow 0.2s',
                zIndex: 2,
                backdropFilter: 'blur(2px)',
                overflow: 'hidden',
                position: 'relative',
                display: 'flex', alignItems: 'center', justifyContent: 'center',
                p: 0,
                minWidth: 0,
                '&:after': holdActive ? {
                  content: '""',
                  position: 'absolute',
                  left: -4, top: -4, right: -4, bottom: -4,
                  borderRadius: 6,
                  boxShadow: '0 0 32px 8px #43a04733',
                  pointerEvents: 'none',
                } : {},
              }}
              onMouseDown={handleMouseDown}
              onMouseUp={handleMouseUp}
              onMouseLeave={handleMouseLeave}
              onTouchStart={handleTouchStart}
              onTouchEnd={handleTouchEnd}
              disabled={holdActive && holdProgress >= 100}
            >
              {/* Progress bar orizzontale sopra la scritta */}
              <Box sx={{
                position: 'absolute',
                left: 0,
                top: 0,
                height: '100%',
                width: `${holdProgress}%`,
                background: 'linear-gradient(90deg, #43a047 60%, #b9f6ca 100%)',
                opacity: 0.35,
                borderRadius: 4,
                zIndex: 1,
                transition: holdActive ? 'width 0.1s linear' : 'width 0.2s',
                pointerEvents: 'none',
              }} />
              {/* Scritta OK sempre centrata sopra la barra */}
              <span style={{
                position: 'relative',
                display: 'flex',
                alignItems: 'center',
                justifyContent: 'center',
                fontWeight: 800,
                fontSize: 28,
                letterSpacing: 1,
                color: '#43a047',
                textShadow: holdActive ? '0 2px 8px #388e3c55' : 'none',
                zIndex: 2,
                width: '100%',
                height: '100%',
                userSelect: 'none',
              }}>OK</span>
            </MuiIconButton>
          </Box>
          <Box sx={{ mt: 2.5, color: '#888', fontSize: 16, fontWeight: 500, letterSpacing: 0.2, textAlign: 'center' }}>
            Tieni premuto il pulsante <b>OK</b> per 3 secondi per confermare
          </Box>
          <DialogActions sx={{ justifyContent: 'center', mt: 2, width: '100%' }}>
            <Button onClick={() => setConfirmOpen(false)} color="inherit" sx={{ fontWeight: 700, fontSize: 17, borderRadius: 3, px: 3, py: 1, background: '#f5f5f5', boxShadow: '0 1px 6px #bbb', border: '1.5px solid #eee' }}>Annulla</Button>
          </DialogActions>
        </Box>
      </Dialog>
    </Box>
  );
} 