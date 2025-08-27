# Rollback Guide - Telemetry BOE

## 🚨 Quando Fare Rollback

- Problemi critici di sicurezza
- Instabilità del sistema
- Errori di configurazione
- Problemi di performance

## 🔄 Rollback Rapido

### 1. Rollback Completo

```bash
# Ferma tutti i servizi
docker-compose down

# Ripristina docker-compose originale
git checkout main -- docker-compose.yml

# Rimuovi configurazioni aggiuntive
rm -rf deploy/
rm -f vpn/buoystage-split.ovpn

# Ripristina configurazione frontend originale
git checkout main -- telemetry_boe_frontend/src/config/api.ts

# Avvia servizi originali
docker-compose up -d
```

### 2. Rollback Parziale

#### Solo Nginx (mantieni VPN)
```bash
# Ferma solo Nginx
docker stop telemetry_nginx
docker rm telemetry_nginx

# Ripristina porte originali nel docker-compose
sed -i 's/expose:/ports:/' docker-compose.yml
sed -i 's/- "8001"/- "8001:8001"/' docker-compose.yml

# Rimuovi sezione reverse-proxy
# (modifica manuale del docker-compose.yml)

# Riavvia backend
docker-compose restart backend
```

#### Solo VPN (mantieni Nginx)
```bash
# Ferma container VPN
docker stop telemetry_vpn_client
docker rm telemetry_vpn_client

# Rimuovi rete VPN dal backend
# (modifica manuale del docker-compose.yml)

# Riavvia backend
docker-compose restart backend
```

## 📋 Checklist Rollback

### Prima del Rollback

- [ ] Backup configurazioni attuali
- [ ] Documenta problemi riscontrati
- [ ] Verifica accesso SSH
- [ ] Notifica team

### Durante il Rollback

- [ ] Ferma servizi gradualmente
- [ ] Verifica integrità dati
- [ ] Test funzionalità critiche
- [ ] Monitora log errori

### Dopo il Rollback

- [ ] Verifica tutti i servizi
- [ ] Test funzionalità base
- [ ] Aggiorna documentazione
- [ ] Analizza cause problemi

## 🔧 Rollback Specifici

### Problemi SSL

```bash
# Rimuovi certificati
rm -rf deploy/certs/

# Disabilita HTTPS in Nginx
sed -i 's/listen 443/listen 80/' deploy/nginx/app.conf

# Riavvia Nginx
docker-compose restart reverse-proxy
```

### Problemi Firewall

```bash
# Disabilita UFW
ufw disable

# Rimuovi regole specifiche
ufw delete allow 80/tcp
ufw delete allow 443/tcp

# Verifica connettività
ping google.com
```

### Problemi VPN

```bash
# Usa configurazione VPN originale
cp vpn/buoystage.ovpn vpn/buoystage-split.ovpn

# Riavvia container VPN
docker-compose restart vpn-client

# Verifica connettività
docker exec telemetry_vpn_client ping 10.8.0.1
```

## 📊 Verifica Post-Rollback

### Test Funzionali

```bash
# Test servizi base
curl -I http://localhost:8001
curl -I http://localhost:5173

# Test MQTT
docker exec telemetry_mqtt mosquitto_pub -h localhost -t test -m ping

# Test VPN (se attivo)
docker exec telemetry_vpn_client ping 10.8.0.1
```

### Verifica Configurazione

```bash
# Stato container
docker-compose ps

# Log servizi
docker-compose logs --tail=20

# Configurazione rete
docker network ls
ip route show
```

## 🚨 Emergenze

### Accesso Bloccato

```bash
# Se SSH non funziona, accedi via console
# Disabilita firewall
ufw disable

# Verifica servizi critici
systemctl status ssh
systemctl status docker
```

### Dati Corrotti

```bash
# Backup immediato
tar -czf emergency-backup-$(date +%Y%m%d-%H%M%S).tar.gz \
  mqtt/data/ \
  telemetry_boe_backend/ \
  docker-compose.yml

# Ripristina da backup precedente
# (se disponibile)
```

## 📞 Supporto Rollback

### Contatti Emergenza

1. **DevOps Lead**: [contatto]
2. **System Admin**: [contatto]
3. **Backup Contact**: [contatto]

### Documentazione Necessaria

- Log errori
- Screenshot problemi
- Timestamp eventi
- Azioni intraprese

## 🔄 Ripristino Post-Rollback

### Analisi Problemi

```bash
# Analizza log
docker-compose logs > rollback-analysis.log

# Verifica risorse
df -h
free -h
docker system df

# Test configurazione
./deploy/test.sh > test-results.log
```

### Correzione e Re-Deploy

1. Identifica cause root
2. Correggi configurazioni
3. Test in ambiente isolato
4. Re-deploy graduale
5. Monitora stabilità

---

**Nota**: Il rollback è una procedura critica. Eseguire sempre con cautela e documentare ogni azione. 