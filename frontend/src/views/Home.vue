<template>
  <div class="home">
    <h1>Bienvenue sur Vue 3</h1>
    <p>Frontend Vue 3 avec environnement Node.js isolé via nodeenv</p>
    
    <div class="api-section">
      <h2>Test de l'API Django</h2>
      <button @click="testApiStatus" :disabled="loading">
        {{ loading ? 'Chargement...' : 'Tester l\'API' }}
      </button>
      
      <div v-if="apiResponse" class="api-response" :class="{ error: apiError }">
        <h3>{{ apiError ? 'Erreur' : 'Réponse de l\'API' }}</h3>
        <pre>{{ JSON.stringify(apiResponse, null, 2) }}</pre>
      </div>
    </div>
    
    <div class="counter-section">
      <h2>Compteur avec Pinia</h2>
      <p>Count: {{ counter.count }}</p>
      <p>Double: {{ counter.doubleCount }}</p>
      
      <div class="buttons">
        <button @click="counter.increment">+1</button>
        <button @click="counter.decrement">-1</button>
        <button @click="counter.reset">Reset</button>
      </div>
    </div>

    <div class="features">
      <h2>Fonctionnalités</h2>
      <ul>
        <li>✅ Vue 3 avec Composition API</li>
        <li>✅ Vue Router pour la navigation</li>
        <li>✅ Pinia pour la gestion d'état</li>
        <li>✅ Vite pour le build</li>
        <li>✅ Environnement Node.js isolé avec nodeenv</li>
        <li>✅ API Django avec CORS configuré</li>
      </ul>

      <h2>Pages de démonstration</h2>
      <div class="demo-links">
        <router-link to="/creer-cookie" class="demo-card">
          <h3>🍪 Créer un Cookie</h3>
          <p>Appelle <code>/api/ma_vue/</code></p>
        </router-link>
        <router-link to="/lire-cookie" class="demo-card">
          <h3>📖 Lire un Cookie</h3>
          <p>Appelle <code>/api/lire_cookie/</code></p>
        </router-link>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref } from 'vue'
import { useCounterStore } from '../stores/counter'

const counter = useCounterStore()
const loading = ref(false)
const apiResponse = ref(null)
const apiError = ref(false)

const testApiStatus = async () => {
  loading.value = true
  apiError.value = false
  apiResponse.value = null
  
  try {
    const response = await fetch('http://localhost:8000/api/status/', {
      credentials: 'include'
    })
    const data = await response.json()
    apiResponse.value = data
  } catch (error) {
    apiError.value = true
    apiResponse.value = {
      error: error.message,
      message: 'Impossible de se connecter à l\'API Django. Assurez-vous que le serveur Django est démarré sur le port 8000.'
    }
  } finally {
    loading.value = false
  }
}
</script>

<style scoped>
.home {
  max-width: 800px;
  margin: 0 auto;
  padding: 2rem;
}

h1 {
  color: #42b883;
  font-size: 2.5rem;
  margin-bottom: 1rem;
}

h2 {
  color: #35495e;
  margin-top: 2rem;
  margin-bottom: 1rem;
}

.api-section {
  background: white;
  padding: 2rem;
  border-radius: 8px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
  margin: 2rem 0;
}

.api-section button {
  margin-bottom: 1rem;
}

.api-response {
  background: #f4f4f4;
  padding: 1rem;
  border-radius: 4px;
  margin-top: 1rem;
  border-left: 4px solid #42b883;
}

.api-response.error {
  background: #fee;
  border-left-color: #e53e3e;
}

.api-response h3 {
  margin-top: 0;
  margin-bottom: 0.5rem;
  color: #35495e;
  font-size: 1rem;
}

.api-response pre {
  margin: 0;
  white-space: pre-wrap;
  word-wrap: break-word;
  font-size: 0.9rem;
  color: #555;
}

.counter-section {
  background: #f4f4f4;
  padding: 2rem;
  border-radius: 8px;
  margin: 2rem 0;
}

.counter-section p {
  font-size: 1.5rem;
  margin: 0.5rem 0;
}

.buttons {
  display: flex;
  gap: 1rem;
  margin-top: 1rem;
}

button {
  background: #42b883;
  color: white;
  border: none;
  padding: 0.75rem 1.5rem;
  border-radius: 4px;
  cursor: pointer;
  font-size: 1rem;
  transition: background 0.3s;
}

button:hover:not(:disabled) {
  background: #35a372;
}

button:disabled {
  opacity: 0.6;
  cursor: not-allowed;
}

.features {
  margin-top: 2rem;
}

.features ul {
  list-style: none;
  padding: 0;
}

.features li {
  padding: 0.5rem 0;
  font-size: 1.1rem;
}

.demo-links {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 1.5rem;
  margin-top: 1.5rem;
}

.demo-card {
  background: white;
  border: 2px solid #42b883;
  border-radius: 8px;
  padding: 1.5rem;
  text-decoration: none;
  transition: all 0.3s;
  display: block;
}

.demo-card:hover {
  transform: translateY(-4px);
  box-shadow: 0 4px 12px rgba(66, 184, 131, 0.3);
}

.demo-card h3 {
  color: #35495e;
  margin: 0 0 0.5rem 0;
  font-size: 1.2rem;
}

.demo-card p {
  color: #666;
  margin: 0;
  font-size: 0.9rem;
}

.demo-card code {
  background: #f4f4f4;
  padding: 0.2rem 0.4rem;
  border-radius: 3px;
  font-size: 0.85rem;
  color: #e83e8c;
}
</style>

