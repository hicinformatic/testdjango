#!/bin/bash

echo "🚀 Démarrage du projet Django + Vue 3"
echo "======================================"
echo ""

# Dossier racine du projet
PROJECT_DIR="/home/charl/testdjango"

# Fichier pour stocker les PIDs
PID_FILE="$PROJECT_DIR/.server_pids"

# Nettoyer les anciens PIDs
rm -f "$PID_FILE"

# Activer l'environnement virtuel
source "$PROJECT_DIR/venv/bin/activate"

echo "📡 Démarrage du backend Django..."
cd "$PROJECT_DIR/backend"
python manage.py runserver > "$PROJECT_DIR/backend.log" 2>&1 &
BACKEND_PID=$!
echo $BACKEND_PID >> "$PID_FILE"
echo "   ✅ Backend lancé (PID: $BACKEND_PID)"
echo "   📋 Logs: $PROJECT_DIR/backend.log"
echo "   🌐 URL: http://localhost:8000"
echo ""

# Attendre que Django démarre
sleep 2

echo "🎨 Démarrage du frontend Vue 3..."
cd "$PROJECT_DIR/frontend"
npm run dev > "$PROJECT_DIR/frontend.log" 2>&1 &
FRONTEND_PID=$!
echo $FRONTEND_PID >> "$PID_FILE"
echo "   ✅ Frontend lancé (PID: $FRONTEND_PID)"
echo "   📋 Logs: $PROJECT_DIR/frontend.log"
echo "   🌐 URL: http://localhost:5173"
echo ""

echo "======================================"
echo "✨ Les deux serveurs sont démarrés !"
echo ""
echo "📍 Ouvrez votre navigateur sur: http://localhost:5173"
echo ""
echo "Pour voir les logs en temps réel:"
echo "  Backend:  tail -f $PROJECT_DIR/backend.log"
echo "  Frontend: tail -f $PROJECT_DIR/frontend.log"
echo ""
echo "Pour arrêter les serveurs:"
echo "  ./stop.sh"
echo ""
echo "======================================"

