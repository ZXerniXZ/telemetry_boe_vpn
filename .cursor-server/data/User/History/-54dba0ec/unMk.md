# Sistema di Registrazione Utenti

Il sistema ora include una feature completa di registrazione utenti con database SQLite.

## 🗄️ **Database Backend**

### **Tabelle Create:**
- **`users`** - Dati utenti (id, username, email, password_hash, role, etc.)
- **`sessions`** - Sessioni attive degli utenti
- **`login_logs`** - Log dei tentativi di accesso

### **Funzionalità Database:**
- ✅ Hashing password con salt
- ✅ Verifica password sicura
- ✅ Gestione sessioni
- ✅ Logging accessi
- ✅ Utente admin di default

## 🔐 **API Backend**

### **Endpoint Disponibili:**

#### **POST `/auth/login`**
- **Descrizione**: Autenticazione utente
- **Body**: `{ username, password }`
- **Risposta**: `{ access_token, user }`

#### **POST `/auth/register`**
- **Descrizione**: Registrazione nuovo utente
- **Body**: `{ username, password, email, full_name, phone? }`
- **Risposta**: `{ user }`

#### **GET `/auth/users`**
- **Descrizione**: Lista tutti gli utenti
- **Risposta**: `[{ user1 }, { user2 }, ...]`

#### **GET `/auth/profile/{user_id}`**
- **Descrizione**: Profilo utente specifico
- **Risposta**: `{ user }`

## 🎨 **Frontend**

### **Pagine Create:**
- **`LoginPage`** - Accesso utenti
- **`RegisterPage`** - Registrazione nuovi utenti

### **Funzionalità:**
- ✅ Form di registrazione completo
- ✅ Validazione campi in tempo reale
- ✅ Navigazione tra login e registrazione
- ✅ Gestione errori e loading states
- ✅ Design Material-UI responsive

## 🚀 **Come Usare**

### **1. Registrazione Nuovo Utente:**
1. Vai su `/register`
2. Compila tutti i campi obbligatori:
   - **Username** (min 3 caratteri)
   - **Password** (min 6 caratteri)
   - **Email** (formato valido)
   - **Nome Completo**
   - **Telefono** (opzionale)
3. Clicca "Registrati"
4. Verrai reindirizzato al login

### **2. Accesso:**
1. Vai su `/login`
2. Inserisci username e password
3. Clicca "Accedi"

### **3. Credenziali di Default:**
- **Admin**: `admin` / `admin123`
- **Nuovi utenti**: Ruolo "user" di default

## 🔧 **Configurazione**

### **Backend:**
Il database SQLite viene creato automaticamente in:
```
telemetry_boe_backend/users.db
```

### **Frontend:**
Le API sono configurate per puntare a:
```
http://localhost:8001/auth/*
```

## 📊 **Sicurezza**

### **Password:**
- Hashing con salt SHA-256
- Salt unico per ogni password
- Verifica sicura

### **Sessioni:**
- Token di accesso con scadenza (24h)
- Logging tentativi di accesso
- Gestione IP e User-Agent

### **Validazione:**
- Username unico
- Email unica
- Password minima 6 caratteri
- Validazione formato email

## 🎯 **Prossimi Sviluppi**

- [ ] Gestione profilo utente
- [ ] Cambio password
- [ ] Recupero password
- [ ] Ruoli e permessi avanzati
- [ ] Dashboard admin per gestione utenti
- [ ] Notifiche email di conferma

## 📝 **Note Tecniche**

- **Database**: SQLite (per sviluppo)
- **Hashing**: SHA-256 con salt
- **Frontend**: React + TypeScript + Material-UI
- **Backend**: FastAPI + SQLite
- **Autenticazione**: Token-based con localStorage 