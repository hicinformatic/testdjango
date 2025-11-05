<template>
  <div class="about">
    <h1>À propos</h1>
    
    <div class="info-card">
      <h2>Configuration du projet</h2>
      <p>
        Ce projet utilise une configuration spéciale pour isoler l'environnement Node.js
        à l'intérieur de l'environnement virtuel Python grâce à <strong>nodeenv</strong>.
      </p>
      
      <h3>Technologies utilisées</h3>
      <ul>
        <li><strong>Backend:</strong> Django (Python)</li>
        <li><strong>Frontend:</strong> Vue 3 (JavaScript)</li>
        <li><strong>Build Tool:</strong> Vite</li>
        <li><strong>Routing:</strong> Vue Router</li>
        <li><strong>State Management:</strong> Pinia</li>
        <li><strong>Isolation:</strong> nodeenv dans venv</li>
      </ul>

      <h3>Avantages de cette approche</h3>
      <ul>
        <li>🔒 Isolation complète de l'environnement Node.js</li>
        <li>📦 Pas besoin d'installation globale de Node.js</li>
        <li>🔄 Facile à reproduire sur d'autres machines</li>
        <li>🎯 Versions de Node.js spécifiques au projet</li>
        <li>🤝 Compatible avec les environnements Python existants</li>
      </ul>
    </div>

    <div class="back-link">
      <router-link to="/">← Retour à l'accueil</router-link>
    </div>
  </div>
</template>

<script setup>
// Ce composant utilise la Composition API de Vue 3
</script>

<style scoped>
.about {
  max-width: 800px;
  margin: 0 auto;
  padding: 2rem;
}

h1 {
  color: #42b883;
  font-size: 2.5rem;
  margin-bottom: 1.5rem;
}

.info-card {
  background: white;
  padding: 2rem;
  border-radius: 8px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
  margin-bottom: 2rem;
}

h2 {
  color: #35495e;
  margin-top: 0;
  margin-bottom: 1rem;
}

h3 {
  color: #42b883;
  margin-top: 1.5rem;
  margin-bottom: 0.75rem;
}

p {
  line-height: 1.6;
  color: #555;
}

ul {
  line-height: 1.8;
  color: #555;
}

.back-link {
  margin-top: 2rem;
}

.back-link a {
  color: #42b883;
  text-decoration: none;
  font-size: 1.1rem;
  transition: color 0.3s;
}

.back-link a:hover {
  color: #35a372;
}
</style>

