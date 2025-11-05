# 🚀 Démarrage Rapide

## ⚡ Méthode Ultra-Rapide (1 seul terminal)

### Démarrer les deux serveurs en une seule commande :

```bash
cd /home/charl/testdjango
./start.sh
```

✅ Les deux serveurs (Django + Vue) démarrent automatiquement en arrière-plan !

### Arrêter les serveurs :

```bash
./stop.sh
```

---

## 🔧 Méthode Alternative (2 terminaux séparés)

### 1️⃣ Terminal 1 - Backend Django

```bash
cd /home/charl/testdjango
./start_backend.sh
```

Ou manuellement :
```bash
source venv/bin/activate
cd backend
python manage.py runserver
```

➡️ Backend disponible sur : **http://localhost:8000**

### 2️⃣ Terminal 2 - Frontend Vue 3

```bash
cd /home/charl/testdjango
./start_frontend.sh
```

Ou manuellement :
```bash
source venv/bin/activate
cd frontend
npm run dev
```

➡️ Frontend disponible sur : **http://localhost:5173**

---

## ✅ C'est tout !

Ouvrez votre navigateur sur **http://localhost:5173** et testez :

- 🏠 **Accueil** - Page d'accueil avec compteur Pinia et test API
- 🍪 **Créer Cookie** - Appelle l'API Django `/api/ma_vue/` et crée un cookie
- 📖 **Lire Cookie** - Appelle l'API Django `/api/lire_cookie/` et lit le cookie
- ℹ️ **À propos** - Documentation du projet

## 📡 API Endpoints

Testez directement l'API :
- http://localhost:8000/api/status/
- http://localhost:8000/api/ma_vue/
- http://localhost:8000/api/lire_cookie/

## 📋 Voir les logs en temps réel

Si vous utilisez `./start.sh`, les logs sont dans des fichiers :

```bash
# Logs du backend Django
tail -f backend.log

# Logs du frontend Vue
tail -f frontend.log
```

## 💡 Astuce

L'environnement Node.js est **automatiquement activé** quand vous activez le venv Python grâce à `nodeenv` !

```bash
source venv/bin/activate
node --version  # ✅ Node.js v20.11.0 disponible !
npm --version   # ✅ npm disponible !
```

---

Pour plus de détails, consultez le [README.md](README.md) complet.

