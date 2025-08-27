# Rollback Guide - Telemetry BOE

## 🚨 Procedure di Rollback

### Rollback Rapido (Raccomandato)

Se qualcosa non funziona dopo il deployment, esegui questi passaggi:

```bash
# 1. Ferma tutti i servizi
docker-compose down

# 2. Torna al branch principale
git checkout main

# 3. Avvia la configurazione precedente
docker-compose up -d

# 4. Verifica che tutto funzioni
docker-compose ps
```

### Rollback Completo

Se il rollback rapido non funziona:

```bash
# 1. Ferma e rimuovi tutto
docker-compose down -v
docker system prune -f

# 2. Rimuovi configurazioni aggiunte
rm -rf deploy/
rm -f vpn/buoystage-split.ovpn

# 3. Ripristina docker-compose originale
git checkout main -- docker-compose.yml

# 4. Avvia servizi originali
docker-compose up -d
```

### Rollback Firewall

Se il firewall blocca l'accesso:

```bash
# 1. Disabilita UFW temporaneamente
ufw disable

# 2. Verifica accesso SSH
ssh user@server

# 3. Reset configurazione UFW
ufw --force reset
ufw default allow incoming
ufw enable

# 4. Abilita solo SSH
ufw allow 22/tcp
```

### Rollback SSL

Se i certificati SSL causano problemi:

```bash
# 1. Rimuovi certificati
rm -rf deploy/certs/

# 2. Modifica configurazione Nginx per HTTP only
# Commenta le righe SSL in deploy/nginx/app.conf

# 3. Riavvia reverse proxy
docker-compose restart reverse-proxy
```

## 🔍 Diagnostica Problemi

### Verifica Stato Servizi

```bash
# Controlla container
docker-compose ps

# Controlla logs
docker-compose logs [service_name]

# Controlla reti
docker network ls
```

### Verifica Porte

```bash
# Controlla porte in uso
netstat -tlnp

# Controlla firewall
ufw status
```

### Verifica VPN

```bash
# Controlla container VPN
docker logs telemetry_vpn_client

# Test connessione
docker exec telemetry_backend ping 10.8.0.1
```

## 📞 Contatti di Emergenza

Se il rollback non funziona:

1. **Accesso SSH**: Mantieni sempre SSH abilitato
2. **Backup**: Usa backup se disponibili
3. **Documentazione**: Consulta DEPLOYMENT_README.md
4. **Logs**: Controlla logs per errori specifici

## ⚠️ Note Importanti

- **Non disabilitare SSH** durante il rollback
- **Mantieni backup** della configurazione originale
- **Testa rollback** in ambiente di sviluppo
- **Documenta modifiche** per future reference

---

**🚨 EMERGENZA**: Se perdi accesso SSH, contatta il provider del server per accesso console. 