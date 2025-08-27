#!/usr/bin/env python3
"""
Script per visualizzare tutti gli utenti presenti nel database di login
"""

import sys
import os
sys.path.append('telemetry_boe_backend/fetch_boe')

from database import UserDatabase

def main():
    print("🔍 Lista utenti nel database di login")
    print("=" * 50)
    
    try:
        # Inizializza il database
        db = UserDatabase()
        
        # Ottieni tutti gli utenti
        users = db.get_all_users()
        
        if not users:
            print("❌ Nessun utente trovato nel database")
            return
        
        print(f"📊 Totale utenti: {len(users)}")
        print()
        
        for i, user in enumerate(users, 1):
            print(f"👤 Utente #{i}")
            print(f"   ID: {user['id']}")
            print(f"   Username: {user['username']}")
            print(f"   Email: {user['email'] or 'N/A'}")
            print(f"   Nome completo: {user['full_name'] or 'N/A'}")
            print(f"   Ruolo: {user['role']}")
            print(f"   Attivo: {'✅ Sì' if user['is_active'] else '❌ No'}")
            print(f"   Telefono: {user['phone'] or 'N/A'}")
            print(f"   Data creazione: {user['created_at'] or 'N/A'}")
            print(f"   Ultimo login: {user['last_login'] or 'Mai'}")
            print("-" * 30)
        
        # Statistiche
        active_users = sum(1 for u in users if u['is_active'])
        admin_users = sum(1 for u in users if u['role'] == 'admin')
        
        print("\n📈 Statistiche:")
        print(f"   • Utenti attivi: {active_users}/{len(users)}")
        print(f"   • Amministratori: {admin_users}")
        print(f"   • Utenti normali: {len(users) - admin_users}")
        
    except Exception as e:
        print(f"❌ Errore durante la lettura del database: {e}")
        return 1
    
    return 0

if __name__ == "__main__":
    exit(main()) 