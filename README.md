# Projet Django + Vue 3 avec nodeenv

Ce projet combine un backend Django et un frontend Vue 3, avec un environnement Node.js isolé grâce à `nodeenv`.

## 📋 Structure du projet

```
testdjango/
├── backend/              # Application Django (anciennement testproject)
│   ├── config/          # Configuration Django
│   ├── testapp/         # Application Django avec API JSON
│   ├── db.sqlite3       # Base de données SQLite
│   └── manage.py        # Script de gestion Django
├── frontend/            # Application Vue 3
│   ├── src/
│   │   ├── router/     # Vue Router
│   │   ├── stores/     # Pinia stores
│   │   ├── views/      # Composants de pages
│   │   └── App.vue     # Composant racine
│   ├── package.json
│   └── vite.config.js
├── venv/               # Environnement virtuel Python + Node.js (nodeenv)
└── README.md           # Ce fichier
```

## 🚀 Installation

### Prérequis

- Python 3.8+ installé sur votre système
- Git (optionnel)

### Étape 1 : Activer l'environnement virtuel

Le projet utilise déjà un environnement virtuel Python avec `nodeenv` intégré. Pour l'activer :

```bash
cd testdjango
source venv/bin/activate
```

> **Note** : L'environnement Node.js est automatiquement activé avec le venv Python !

### Étape 2 : Vérifier les installations

```bash
# Vérifier Python
python --version

# Vérifier Node.js (installé via nodeenv)
node --version  # Devrait afficher v20.11.0

# Vérifier npm
npm --version
```

### Étape 3 : Installer les dépendances Python (si nécessaire)

```bash
pip install django django-cors-headers nodeenv
```

### Étape 4 : Installer les dépendances frontend (si nécessaire)

```bash
cd frontend
npm install
cd ..
```

## 🏃 Lancement du projet

### ⚡ Méthode rapide (recommandée)

Lancez les deux serveurs avec une seule commande :

```bash
cd testdjango
./start.sh
```

Pour arrêter les serveurs :

```bash
./stop.sh
```

Les logs sont disponibles dans `backend.log` et `frontend.log`.

---

### 🔧 Méthode manuelle (2 terminaux)

**Terminal 1 - Backend Django :**

```bash
cd testdjango
source venv/bin/activate
cd backend
python manage.py runserver
```

Le serveur Django sera accessible sur : **http://localhost:8000**

**Terminal 2 - Frontend Vue 3 :**

```bash
cd testdjango
source venv/bin/activate
cd frontend
npm run dev
```

Le serveur de développement Vite sera accessible sur : **http://localhost:5173**

## 🔌 API Endpoints

Le backend Django expose les endpoints suivants (tous renvoient du JSON) :

- **GET** `/api/status/` - Statut de l'API
- **GET** `/api/ma_vue/` - Exemple avec création de cookie
- **GET** `/api/lire_cookie/` - Exemple de lecture de cookie

### Exemples de requêtes

```bash
# Tester l'API status
curl http://localhost:8000/api/status/

# Tester la vue avec cookie
curl http://localhost:8000/api/ma_vue/

# Lire le cookie
curl http://localhost:8000/api/lire_cookie/ --cookie "utilisateur=Alice"
```

## 🎨 Fonctionnalités du Frontend

Le frontend Vue 3 inclut :

- ✅ **Vue 3** avec Composition API
- ✅ **Vue Router** pour la navigation
- ✅ **Pinia** pour la gestion d'état (store de compteur)
- ✅ **Vite** comme outil de build ultra-rapide
- ✅ **Intégration API** avec le backend Django
- ✅ **CORS** configuré pour communiquer avec Django

### Pages disponibles

- `/` - Page d'accueil avec test API et compteur Pinia
- `/creer-cookie` - Page qui appelle `/api/ma_vue/` pour créer un cookie
- `/lire-cookie` - Page qui appelle `/api/lire_cookie/` pour lire le cookie
- `/about` - Page "À propos" avec la documentation

## 🔧 Configuration

### CORS

Le backend Django est configuré pour accepter les requêtes du frontend Vue :

```python
# backend/config/settings.py
CORS_ALLOWED_ORIGINS = [
    "http://localhost:5173",
    "http://127.0.0.1:5173",
]
CORS_ALLOW_CREDENTIALS = True
```

### Environnement Node.js isolé

Le projet utilise `nodeenv` pour créer un environnement Node.js isolé à l'intérieur du venv Python :

```bash
# Commande utilisée pour créer l'environnement
nodeenv -p --node=20.11.0
```

Avantages :
- 🔒 Isolation complète de Node.js
- 📦 Pas d'installation globale nécessaire
- 🔄 Facile à reproduire
- 🎯 Version de Node.js spécifique au projet

## 📝 Scripts disponibles

### Backend (Django)

```bash
cd backend

# Lancer le serveur de développement
python manage.py runserver

# Créer les migrations
python manage.py makemigrations

# Appliquer les migrations
python manage.py migrate

# Créer un superutilisateur
python manage.py createsuperuser

# Accéder au shell Django
python manage.py shell
```

### Frontend (Vue 3)

```bash
cd frontend

# Lancer le serveur de développement
npm run dev

# Build pour la production
npm run build

# Prévisualiser le build de production
npm run preview
```

## 🏗️ Build de production

### 1. Compiler le frontend

```bash
cd frontend
npm run build
```

Cela créera un dossier `frontend/dist/` avec les fichiers compilés.

### 2. Configurer Django pour servir le frontend

Vous pouvez configurer Django pour servir les fichiers statiques du frontend compilé en production.

## 🐛 Dépannage

### Le frontend ne peut pas se connecter au backend

1. Vérifiez que le serveur Django tourne sur le port 8000
2. Vérifiez que CORS est bien configuré dans `backend/config/settings.py`
3. Ouvrez la console du navigateur pour voir les erreurs

### Node.js n'est pas trouvé

1. Assurez-vous d'avoir activé le venv : `source venv/bin/activate`
2. Vérifiez l'installation : `node --version`
3. Si nécessaire, réinstallez : `nodeenv -p --node=20.11.0`

### Erreur lors de npm install

Si vous avez des warnings `EBADENGINE`, c'est normal. Les packages fonctionnent malgré tout avec Node.js 20.11.0.

## 📚 Technologies utilisées

### Backend
- **Django 5.2** - Framework web Python
- **django-cors-headers** - Gestion CORS
- **SQLite** - Base de données

### Frontend
- **Vue 3** - Framework JavaScript progressif
- **Vue Router 4** - Routage officiel pour Vue
- **Pinia** - Gestion d'état moderne pour Vue
- **Vite** - Outil de build ultra-rapide

### Outils
- **Python venv** - Environnement virtuel Python
- **nodeenv** - Environnement Node.js isolé

## 📄 Licence

Ce projet est un exemple de démonstration.

## 🤝 Contribution

N'hésitez pas à forker ce projet et à l'améliorer !

---

**Note** : Ce projet utilise une architecture séparée frontend/backend. Le frontend communique avec le backend via une API REST JSON.

