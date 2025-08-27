import React from 'react';
import { Drawer, Box, List, ListItemButton, ListItemIcon, ListItemText, Divider } from '@mui/material';
import MapIcon from '@mui/icons-material/Map';
import BuoyIcon from '@mui/icons-material/Adjust';
import AdminPanelSettingsIcon from '@mui/icons-material/AdminPanelSettings';
import { Link, useLocation } from 'react-router-dom';
import { useAuth } from '../../shared/hooks/useAuth';

const drawerWidth = 220;

function SideMenu({ open, onClose }: { open: boolean; onClose: () => void }) {
  const location = useLocation();
  const { user } = useAuth();
  
  const isAdmin = user?.role === 'admin';
  
  // Debug log
  console.log('SideMenu - User:', user);
  console.log('SideMenu - isAdmin:', isAdmin);
  console.log('SideMenu - user role:', user?.role);
  console.log('SideMenu - User object:', JSON.stringify(user, null, 2));
  
  return (
    <Drawer anchor="left" open={open} onClose={onClose}>
      <Box sx={{ width: drawerWidth, bgcolor: 'white', color: 'black', p: 2, pt: '64px' }} role="presentation">
        <List>
          <ListItemButton
            component={Link}
            to="/"
            selected={location.pathname === '/'}
            onClick={onClose}
            sx={{ color: 'black' }}
          >
            <ListItemIcon sx={{ color: 'black' }}>
              <MapIcon />
            </ListItemIcon>
            <ListItemText primary="Mappa" sx={{ color: 'black' }} />
          </ListItemButton>
          <ListItemButton
            component={Link}
            to="/boe"
            selected={location.pathname.startsWith('/boe')}
            onClick={onClose}
            sx={{ color: 'black' }}
          >
            <ListItemIcon sx={{ color: 'black' }}>
              <BuoyIcon />
            </ListItemIcon>
            <ListItemText primary="Boe" sx={{ color: 'black' }} />
          </ListItemButton>
          
          {isAdmin && (
            <>
              <Divider sx={{ my: 1 }} />
              <ListItemButton
                component={Link}
                to="/admin"
                selected={location.pathname === '/admin'}
                onClick={onClose}
                sx={{ color: 'black' }}
              >
                <ListItemIcon sx={{ color: 'black' }}>
                  <AdminPanelSettingsIcon />
                </ListItemIcon>
                <ListItemText primary="Gestione Utenti" sx={{ color: 'black' }} />
              </ListItemButton>
            </>
          )}
        </List>
      </Box>
    </Drawer>
  );
}

export default SideMenu; 