import { createRouter, createWebHistory } from 'vue-router'
import Home from '../views/Home.vue'
import About from '../views/About.vue'
import CookieSet from '../views/CookieSet.vue'
import CookieRead from '../views/CookieRead.vue'

const routes = [
  {
    path: '/',
    name: 'Home',
    component: Home
  },
  {
    path: '/about',
    name: 'About',
    component: About
  },
  {
    path: '/creer-cookie',
    name: 'CookieSet',
    component: CookieSet
  },
  {
    path: '/lire-cookie',
    name: 'CookieRead',
    component: CookieRead
  }
]

const router = createRouter({
  history: createWebHistory(import.meta.env.BASE_URL),
  routes
})

export default router

