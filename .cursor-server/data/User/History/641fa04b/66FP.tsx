import React from 'react';
import { AppBar, Toolbar, IconButton, Typography, Box, Badge, Button, Menu, MenuItem, Avatar, useTheme, useMediaQuery } from '@mui/material';
import MenuIcon from '@mui/icons-material/Menu';
import FiberManualRecordIcon from '@mui/icons-material/FiberManualRecord';
import SatelliteAltRoundedIcon from '@mui/icons-material/SatelliteAltRounded';
import SignalCellular0BarRoundedIcon from '@mui/icons-material/SignalCellular0BarRounded';
import SignalCellular1BarRoundedIcon from '@mui/icons-material/SignalCellular1BarRounded';
import SignalCellular2BarRoundedIcon from '@mui/icons-material/SignalCellular2BarRounded';
import SignalCellular3BarRoundedIcon from '@mui/icons-material/SignalCellular3BarRounded';
import SignalCellular4BarRoundedIcon from '@mui/icons-material/SignalCellular4BarRounded';
import WarningAmberRoundedIcon from '@mui/icons-material/WarningAmberRounded';
import AccountCircleIcon from '@mui/icons-material/AccountCircle';
import LogoutIcon from '@mui/icons-material/Logout';


function TopBar({ boaCount, onMenuClick, selectedVehicle, user, onLogout }: { 
  boaCount: number; 
  onMenuClick: () => void; 
  selectedVehicle: any | null;
  user?: { username: string; role: string } | null;
  onLogout?: () => void;
}) {
  const theme = useTheme();
  const isMobile = useMediaQuery(theme.breakpoints.down('sm'));

  const now = new Date();
  const timeStr = now.toLocaleTimeString();
  const connected = boaCount > 0;
  // Calcolo link quality
  let linkQuality: number | null = null;
  if (selectedVehicle && selectedVehicle.SYS_STATUS && typeof selectedVehicle.SYS_STATUS.drop_rate_comm === 'number') {
    linkQuality = 100 - selectedVehicle.SYS_STATUS.drop_rate_comm / 100.0;
  }
  let SignalIcon = SignalCellular0BarRoundedIcon;
  if (linkQuality !== null) {
    if (linkQuality >= 75) SignalIcon = SignalCellular4BarRoundedIcon;
    else if (linkQuality >= 50) SignalIcon = SignalCellular3BarRoundedIcon;
    else if (linkQuality >= 25) SignalIcon = SignalCellular2BarRoundedIcon;
    else if (linkQuality >= 1) SignalIcon = SignalCellular1BarRoundedIcon;
    else SignalIcon = SignalCellular0BarRoundedIcon;
  }
  // Determina se la boa è offline
  const isOffline = selectedVehicle && selectedVehicle.isonline !== true;
  const isNoBoa = !selectedVehicle || isOffline;
  const iconStyle = isNoBoa ? { color: '#bbb', opacity: 0.5, filter: 'grayscale(1) brightness(1.2)' } : {};
  
  // Menu utente
  const [anchorEl, setAnchorEl] = React.useState<null | HTMLElement>(null);
  const open = Boolean(anchorEl);
  const handleClick = (event: React.MouseEvent<HTMLElement>) => {
    setAnchorEl(event.currentTarget);
  };
  const handleClose = () => {
    setAnchorEl(null);
  };
  const handleLogout = () => {
    handleClose();
    onLogout?.();
  };
  return (
    <AppBar 
      position="fixed" 
      color="default" 
      elevation={1} 
      sx={{ 
        bgcolor: 'white', 
        color: 'black', 
        zIndex: 1201,
        height: isMobile ? '48px' : '64px' // Riduce l'altezza su mobile
      }}
    >
      <Toolbar 
        sx={{ 
          justifyContent: 'space-between',
          minHeight: isMobile ? '48px' : '64px', // Riduce l'altezza minima su mobile
          px: isMobile ? 1 : 2, // Riduce il padding orizzontale su mobile
          py: isMobile ? 0.5 : 1 // Riduce il padding verticale su mobile
        }}
      >
        <Box sx={{ display: 'flex', alignItems: 'center' }}>
          <IconButton 
            edge="start" 
            color="inherit" 
            aria-label="menu" 
            onClick={onMenuClick}
            sx={{
              p: isMobile ? 0.5 : 1, // Riduce il padding del pulsante su mobile
              '& .MuiSvgIcon-root': {
                fontSize: isMobile ? '20px' : '24px' // Riduce la dimensione dell'icona su mobile
              }
            }}
          >
            <MenuIcon />
          </IconButton>
        </Box>
        <Box sx={{ display: 'flex', alignItems: 'center', gap: isMobile ? 1 : 2 }}>
          {/* Icone stato connessione e satelliti */}
          <Box sx={{ display: 'flex', alignItems: 'center', gap: isMobile ? 0.5 : 1 }}>
            <SignalIcon
              fontSize={isMobile ? "small" : "medium"}
              sx={{ ...iconStyle }}
            />
            <Box sx={{ position: 'relative', display: 'inline-flex', alignItems: 'center' }}>
              <SatelliteAltRoundedIcon
                fontSize={isMobile ? "small" : "medium"}
                sx={{ ...iconStyle }}
              />
              {/* Mostra badge satelliti solo se c'è una boa online selezionata */}
              {selectedVehicle && selectedVehicle.isonline === true && typeof selectedVehicle.GPS_RAW_INT?.satellites_visible === 'number' && (
                <Box sx={{
                  position: 'absolute',
                  top: isMobile ? -4 : -6,
                  right: isMobile ? -8 : -10,
                  bgcolor: '#1976d2',
                  color: 'white',
                  borderRadius: '50%',
                  fontSize: isMobile ? 9 : 11,
                  fontWeight: 700,
                  px: isMobile ? 0.5 : 0.7,
                  py: isMobile ? 0.05 : 0.1,
                  minWidth: isMobile ? 14 : 18,
                  textAlign: 'center',
                  boxShadow: '0 1px 4px rgba(0,0,0,0.15)',
                }}>
                  {selectedVehicle.GPS_RAW_INT.satellites_visible}
                </Box>
              )}
            </Box>
            {/* Simbolo attenzione rosso se offline */}
            {selectedVehicle && selectedVehicle.isonline !== true && (
              <WarningAmberRoundedIcon sx={{ 
                color: 'red', 
                fontSize: isMobile ? 20 : 28, 
                ml: isMobile ? 0.5 : 1 
              }} />
            )}
          </Box>
          <Typography 
            variant={isMobile ? "body2" : "h6"} 
            sx={{ 
              fontWeight: 500, 
              flex: 1, 
              textAlign: 'center', 
              minWidth: isMobile ? 80 : 120,
              fontSize: isMobile ? '14px' : undefined
            }}
          >
            {timeStr}
          </Typography>
          <Badge
            color={connected ? 'success' : 'error'}
            badgeContent={connected ? boaCount : 'Nessuna'}
            anchorOrigin={{ vertical: 'top', horizontal: 'right' }}
            sx={{ 
              mr: isMobile ? 1 : 2,
              '& .MuiBadge-badge': {
                fontSize: isMobile ? '10px' : '12px',
                minWidth: isMobile ? '16px' : '20px',
                height: isMobile ? '16px' : '20px'
              }
            }}
          >
            <FiberManualRecordIcon sx={{ 
              color: connected ? 'green' : 'red',
              fontSize: isMobile ? '16px' : '20px'
            }} />
          </Badge>
          
          {/* Menu utente */}
          {user && (
            <>
              <Button
                onClick={handleClick}
                sx={{ 
                  color: 'inherit', 
                  textTransform: 'none',
                  display: 'flex',
                  alignItems: 'center',
                  gap: isMobile ? 0.5 : 1,
                  p: isMobile ? 0.5 : 1,
                  minWidth: 'auto'
                }}
              >
                <Avatar sx={{ 
                  width: isMobile ? 24 : 32, 
                  height: isMobile ? 24 : 32, 
                  bgcolor: '#1976d2',
                  fontSize: isMobile ? '12px' : '16px'
                }}>
                  {user.username.charAt(0).toUpperCase()}
                </Avatar>
                <Box sx={{ display: { xs: 'none', sm: 'block' } }}>
                  <Typography variant="body2" sx={{ fontWeight: 500 }}>
                    {user.username}
                  </Typography>
                  <Typography variant="caption" sx={{ color: '#666' }}>
                    {user.role}
                  </Typography>
                </Box>
              </Button>
              <Menu
                anchorEl={anchorEl}
                open={open}
                onClose={handleClose}
                anchorOrigin={{
                  vertical: 'bottom',
                  horizontal: 'right',
                }}
                transformOrigin={{
                  vertical: 'top',
                  horizontal: 'right',
                }}
              >
                <MenuItem onClick={handleLogout}>
                  <LogoutIcon sx={{ mr: 1 }} />
                  Logout
                </MenuItem>
              </Menu>
            </>
          )}
        </Box>
      </Toolbar>
    </AppBar>
  );
}

export default TopBar; 