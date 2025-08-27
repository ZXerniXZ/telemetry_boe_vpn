# VPN Management Scripts

Script per gestire la connessione VPN usando il certificato `buoystage.ovpn`.

## File inclusi

- `buoystage.ovpn` - File di configurazione VPN
- `connect_vpn.sh` - Script per connettere alla VPN
- `disconnect_vpn.sh` - Script per disconnettere dalla VPN
- `setup_frontend_access.sh` - Script per configurare accesso frontend dall'esterno
- `restore_routing.sh` - Script per ripristinare routing originale
- `README.md` - Questo file

## Utilizzo

### Connettere alla VPN
```bash
cd /root/vpn
./connect_vpn.sh
```

### Disconnettere dalla VPN
```bash
cd /root/vpn
./disconnect_vpn.sh
```

### Configurare accesso frontend dall'esterno VPN
```bash
cd /root/vpn
./setup_frontend_access.sh
```

### Ripristinare routing originale
```bash
cd /root/vpn
./restore_routing.sh
```

### Verificare lo stato della VPN
```bash
# Controlla se la VPN è attiva
ps aux | grep openvpn

# Controlla l'interfaccia VPN
ip addr show tun0

# Controlla il routing
ip route show
```

## Accesso ai servizi

### Con VPN attiva e routing configurato:
- **Frontend React**: http://165.227.133.135:5173 ✅
- **Backend API**: http://165.227.133.135:8001 ✅
- **Documentazione API**: http://165.227.133.135:8001/docs

### Test accesso:
```bash
# Test frontend
curl -I http://165.227.133.135:5173

# Test backend
curl -I http://165.227.133.135:8001

# Test API docs
curl -I http://165.227.133.135:8001/docs
```

## Informazioni tecniche

- **Server VPN**: 18.198.0.86:1194
- **Protocollo**: UDP
- **Interfaccia**: tun0
- **Log**: /var/log/openvpn.log
- **PID**: /var/run/openvpn.pid
- **Policy Routing**: Tabella 100 per bypass VPN

## Note importanti

⚠️ **Attenzione**: Quando la VPN è connessa, il routing di default cambia e questo può causare:
- Disconnessione SSH
- Cambio dell'IP pubblico visibile
- Reindirizzamento di tutto il traffico attraverso la VPN

### Per rendere visibile il frontend dall'esterno:
1. Connetti la VPN: `./connect_vpn.sh`
2. Configura l'accesso: `./setup_frontend_access.sh`
3. I servizi saranno accessibili dall'esterno

### Per ripristinare l'accesso SSH
Se la connessione SSH cade dopo aver connesso la VPN:
1. Disconnetti la VPN: `./disconnect_vpn.sh`
2. Riconnetti via SSH
3. Riconnetti la VPN se necessario

## Troubleshooting

### VPN non si connette
```bash
# Controlla i log
tail -f /var/log/openvpn.log

# Verifica il file di configurazione
cat buoystage.ovpn | head -20
```

### Frontend non accessibile dall'esterno
```bash
# Riconfigura l'accesso
./setup_frontend_access.sh

# Verifica il routing
ip route show

# Controlla le regole policy
ip rule show
```

### VPN connessa ma non funziona
```bash
# Controlla il routing
ip route show

# Testa la connessione
ping 8.8.8.8
```

### Disconnessione forzata
```bash
# Termina tutti i processi OpenVPN
sudo killall openvpn

# Rimuovi il file PID
sudo rm -f /var/run/openvpn.pid

# Ripristina routing
./restore_routing.sh
``` 