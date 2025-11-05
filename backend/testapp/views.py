# Create your views here.
from django.http import JsonResponse

def ma_vue(request):
    # Créer une réponse JSON
    data = {
        'message': 'Voici une réponse avec un cookie !',
        'status': 'success',
        'cookie_set': True
    }
    
    response = JsonResponse(data)

    # Ajouter un cookie
    response.set_cookie(
        'utilisateur',        # nom du cookie
        'Alice',            # valeur du cookie
        httponly=True,            # empêche l'accès via JavaScript
        secure=False,             # True si tu veux le limiter au HTTPS
        samesite='Lax'            # protection CSRF (peut être 'Lax', 'Strict' ou 'None')
    )

    return response

def lire_cookie(request):
    utilisateur = request.COOKIES.get('utilisateur', 'inconnu')
    data = {
        'message': f'Bonjour {utilisateur} !',
        'utilisateur': utilisateur,
        'cookie_found': utilisateur != 'inconnu'
    }
    return JsonResponse(data)

def api_status(request):
    """API endpoint pour tester la connexion frontend-backend"""
    data = {
        'status': 'ok',
        'message': 'API Django fonctionnelle',
        'backend': 'Django 5.2',
        'frontend': 'Vue 3'
    }
    return JsonResponse(data)
