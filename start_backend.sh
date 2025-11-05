#!/bin/bash

# Script pour démarrer le backend Django

echo "🚀 Démarrage du backend Django..."
echo ""

# Activer l'environnement virtuel
source venv/bin/activate

# Se déplacer dans le dossier backend
cd backend

# Lancer le serveur Django
echo "✅ Backend Django disponible sur http://localhost:8000"
echo "📡 API disponibles:"
echo "   - http://localhost:8000/api/status/"
echo "   - http://localhost:8000/api/ma_vue/"
echo "   - http://localhost:8000/api/lire_cookie/"
echo ""

python manage.py runserver

