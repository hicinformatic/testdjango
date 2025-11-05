#!/bin/bash

echo "🛑 Arrêt des serveurs Django + Vue 3"
echo "======================================"
echo ""

PROJECT_DIR="/home/charl/testdjango"
PID_FILE="$PROJECT_DIR/.server_pids"

if [ ! -f "$PID_FILE" ]; then
    echo "❌ Aucun serveur en cours d'exécution (fichier PID introuvable)"
    echo ""
    echo "Si des serveurs tournent encore, arrêtez-les manuellement:"
    echo "  pkill -f 'python manage.py runserver'"
    echo "  pkill -f 'vite'"
    exit 1
fi

echo "📡 Arrêt du backend Django..."
BACKEND_PID=$(head -n 1 "$PID_FILE")
if kill -0 $BACKEND_PID 2>/dev/null; then
    kill $BACKEND_PID
    echo "   ✅ Backend arrêté (PID: $BACKEND_PID)"
else
    echo "   ⚠️  Backend déjà arrêté"
fi

echo ""
echo "🎨 Arrêt du frontend Vue 3..."
FRONTEND_PID=$(tail -n 1 "$PID_FILE")
if kill -0 $FRONTEND_PID 2>/dev/null; then
    kill $FRONTEND_PID
    echo "   ✅ Frontend arrêté (PID: $FRONTEND_PID)"
else
    echo "   ⚠️  Frontend déjà arrêté"
fi

# Nettoyer le fichier PID
rm -f "$PID_FILE"

# Nettoyer les processus orphelins potentiels
pkill -f "python manage.py runserver" 2>/dev/null
pkill -f "vite" 2>/dev/null

echo ""
echo "======================================"
echo "✅ Tous les serveurs sont arrêtés"
echo "======================================"

