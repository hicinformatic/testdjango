<template>
  <div class="cookie-page">
    <h1>Lire un Cookie</h1>
    <p>Cette page appelle l'endpoint Django <code>/api/lire_cookie/</code> qui lit le cookie "utilisateur".</p>
    
    <div class="info-box">
      <p>ℹ️ Pour que cela fonctionne, vous devez d'abord créer le cookie via la page précédente.</p>
      <router-link to="/creer-cookie" class="link-button">
        ← Créer un cookie d'abord
      </router-link>
    </div>

    <button @click="lireCookie" :disabled="loading">
      {{ loading ? 'Chargement...' : 'Lire le Cookie' }}
    </button>

    <div v-if="response" class="response-box" :class="{ error: isError }">
      <h2>{{ isError ? '❌ Erreur' : '✅ Réponse' }}</h2>
      <pre>{{ JSON.stringify(response, null, 2) }}</pre>
      
      <div v-if="!isError && response.cookie_found" class="success-message">
        <p>🎉 Cookie trouvé ! L'utilisateur est : <strong>{{ response.utilisateur }}</strong></p>
      </div>

      <div v-else-if="!isError && !response.cookie_found" class="warning-message">
        <p>⚠️ Aucun cookie trouvé. Utilisateur par défaut : "{{ response.utilisateur }}"</p>
        <router-link to="/creer-cookie" class="link-button">
          → Créer un cookie maintenant
        </router-link>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref } from 'vue'

const loading = ref(false)
const response = ref(null)
const isError = ref(false)

const lireCookie = async () => {
  loading.value = true
  isError.value = false
  response.value = null
  
  try {
    const res = await fetch('http://localhost:8000/api/lire_cookie/', {
      method: 'GET',
      credentials: 'include' // Important pour envoyer les cookies
    })
    const data = await res.json()
    response.value = data
  } catch (error) {
    isError.value = true
    response.value = {
      error: error.message,
      message: 'Impossible de se connecter à l\'API Django. Vérifiez que le serveur Django tourne sur le port 8000.'
    }
  } finally {
    loading.value = false
  }
}
</script>

<style scoped>
.cookie-page {
  max-width: 800px;
  margin: 0 auto;
  padding: 2rem;
}

h1 {
  color: #42b883;
  margin-bottom: 1rem;
}

p {
  color: #555;
  line-height: 1.6;
  margin-bottom: 1rem;
}

code {
  background: #f4f4f4;
  padding: 0.2rem 0.5rem;
  border-radius: 3px;
  font-family: monospace;
  color: #e83e8c;
}

.info-box {
  background: #e3f2fd;
  border-left: 4px solid #2196f3;
  padding: 1rem;
  border-radius: 4px;
  margin-bottom: 1.5rem;
}

.info-box p {
  margin: 0 0 0.75rem 0;
  color: #1565c0;
}

button {
  background: #42b883;
  color: white;
  border: none;
  padding: 1rem 2rem;
  border-radius: 4px;
  cursor: pointer;
  font-size: 1.1rem;
  transition: background 0.3s;
  margin-bottom: 2rem;
}

button:hover:not(:disabled) {
  background: #35a372;
}

button:disabled {
  opacity: 0.6;
  cursor: not-allowed;
}

.response-box {
  background: white;
  border: 2px solid #42b883;
  border-radius: 8px;
  padding: 1.5rem;
  margin-top: 1.5rem;
}

.response-box.error {
  border-color: #e53e3e;
  background: #fff5f5;
}

.response-box h2 {
  margin-top: 0;
  color: #35495e;
  font-size: 1.3rem;
}

pre {
  background: #f8f8f8;
  padding: 1rem;
  border-radius: 4px;
  overflow-x: auto;
  color: #333;
  font-size: 0.9rem;
}

.success-message {
  margin-top: 1rem;
  padding-top: 1rem;
  border-top: 1px solid #e0e0e0;
}

.success-message p {
  color: #42b883;
  font-weight: 500;
}

.warning-message {
  margin-top: 1rem;
  padding-top: 1rem;
  border-top: 1px solid #e0e0e0;
}

.warning-message p {
  color: #ff9800;
  font-weight: 500;
  margin-bottom: 1rem;
}

.link-button {
  display: inline-block;
  background: #35495e;
  color: white;
  padding: 0.75rem 1.5rem;
  border-radius: 4px;
  text-decoration: none;
  transition: background 0.3s;
}

.link-button:hover {
  background: #2c3e50;
}
</style>

