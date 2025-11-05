#!/bin/bash

# Script pour démarrer le frontend Vue 3

echo "🎨 Démarrage du frontend Vue 3..."
echo ""

# Activer l'environnement virtuel (avec nodeenv)
source venv/bin/activate

# Se déplacer dans le dossier frontend
cd frontend

# Lancer le serveur de développement Vite
echo "✅ Frontend Vue 3 disponible sur http://localhost:5173"
echo ""

npm run dev

