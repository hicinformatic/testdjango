<template>
  <div id="app">
    <nav class="navbar">
      <div class="nav-container">
        <div class="logo">
          <img src="./assets/vue.svg" alt="Vue logo" class="logo-img" />
          <span>Vue 3 + Django</span>
        </div>
        <div class="nav-links">
          <router-link to="/" class="nav-link">Accueil</router-link>
          <router-link to="/creer-cookie" class="nav-link">Créer Cookie</router-link>
          <router-link to="/lire-cookie" class="nav-link">Lire Cookie</router-link>
          <router-link to="/about" class="nav-link">À propos</router-link>
        </div>
      </div>
    </nav>
    
    <main class="main-content">
      <router-view />
    </main>

    <footer class="footer">
      <p>Frontend Vue 3 avec environnement Node.js isolé (nodeenv)</p>
    </footer>
  </div>
</template>

<script setup>
// Ce composant utilise la Composition API de Vue 3
</script>

<style>
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

#app {
  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, Cantarell, sans-serif;
  -webkit-font-smoothing: antialiased;
  -moz-osx-font-smoothing: grayscale;
  min-height: 100vh;
  display: flex;
  flex-direction: column;
  background: #f8f9fa;
}

.navbar {
  background: white;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
  padding: 1rem 0;
}

.nav-container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 2rem;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.logo {
  display: flex;
  align-items: center;
  gap: 0.75rem;
  font-weight: 600;
  font-size: 1.25rem;
  color: #35495e;
}

.logo-img {
  width: 32px;
  height: 32px;
}

.nav-links {
  display: flex;
  gap: 2rem;
}

.nav-link {
  color: #35495e;
  text-decoration: none;
  font-weight: 500;
  padding: 0.5rem 1rem;
  border-radius: 4px;
  transition: all 0.3s;
}

.nav-link:hover {
  background: #f0f0f0;
  color: #42b883;
}

.nav-link.router-link-active {
  color: #42b883;
  background: #f0f9f4;
}

.main-content {
  flex: 1;
  padding: 2rem 0;
}

.footer {
  background: white;
  padding: 1.5rem;
  text-align: center;
  color: #666;
  border-top: 1px solid #e0e0e0;
}

button {
  cursor: pointer;
  font-family: inherit;
}

button:focus {
  outline: 2px solid #42b883;
  outline-offset: 2px;
}
</style>
