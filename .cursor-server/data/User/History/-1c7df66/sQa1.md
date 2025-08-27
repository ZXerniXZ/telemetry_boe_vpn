# VPN Management Scripts

Script per gestire la connessione VPN usando il certificato `buoystage.ovpn`.

## File inclusi

- `buoystage.ovpn` - File di configurazione VPN
- `connect_vpn.sh` - Script per connettere alla VPN
- `disconnect_vpn.sh` - Script per disconnettere dalla VPN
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

### Verificare lo stato della VPN
```bash
# Controlla se la VPN è attiva
ps aux | grep openvpn

# Controlla l'interfaccia VPN
ip addr show tun0

# Controlla il routing
ip route show
```

## Informazioni tecniche

- **Server VPN**: 18.198.0.86:1194
- **Protocollo**: UDP
- **Interfaccia**: tun0
- **Log**: /var/log/openvpn.log
- **PID**: /var/run/openvpn.pid

## Note importanti

⚠️ **Attenzione**: Quando la VPN è connessa, il routing di default cambia e questo può causare:
- Disconnessione SSH
- Cambio dell'IP pubblico visibile
- Reindirizzamento di tutto il traffico attraverso la VPN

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
``` 