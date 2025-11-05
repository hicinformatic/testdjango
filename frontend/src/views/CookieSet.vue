<template>
  <div class="cookie-page">
    <h1>Créer un Cookie</h1>
    <p>Cette page appelle l'endpoint Django <code>/api/ma_vue/</code> qui définit un cookie.</p>
    
    <button @click="creerCookie" :disabled="loading">
      {{ loading ? 'Chargement...' : 'Créer le Cookie' }}
    </button>

    <div v-if="response" class="response-box" :class="{ error: isError }">
      <h2>{{ isError ? '❌ Erreur' : '✅ Réponse' }}</h2>
      <pre>{{ JSON.stringify(response, null, 2) }}</pre>
      
      <div v-if="!isError" class="success-message">
        <p>✨ Le cookie "utilisateur" a été défini avec la valeur "Alice"</p>
        <router-link to="/lire-cookie" class="next-link">
          → Aller lire le cookie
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

const creerCookie = async () => {
  loading.value = true
  isError.value = false
  response.value = null
  
  try {
    const res = await fetch('http://localhost:8000/api/ma_vue/', {
      method: 'GET',
      credentials: 'include' // Important pour envoyer/recevoir les cookies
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
  margin-bottom: 1.5rem;
}

code {
  background: #f4f4f4;
  padding: 0.2rem 0.5rem;
  border-radius: 3px;
  font-family: monospace;
  color: #e83e8c;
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
  margin-bottom: 1rem;
}

.next-link {
  display: inline-block;
  background: #35495e;
  color: white;
  padding: 0.75rem 1.5rem;
  border-radius: 4px;
  text-decoration: none;
  transition: background 0.3s;
}

.next-link:hover {
  background: #2c3e50;
}
</style>

