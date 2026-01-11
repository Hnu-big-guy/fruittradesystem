<template>
  <div class="redirect-container">
    <div class="redirect-content">
      <h2>🏠 跳转到用户网站</h2>
      <p>当前页面位于管理后台，将自动跳转到用户网站</p>
      <p v-if="countdown > 0">{{ countdown }}秒后自动跳转</p>
      <button @click="redirectNow" class="redirect-btn">立即跳转</button>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'

const countdown = ref(3)

const getUserDomain = () => {
  if (import.meta.env.DEV) {
    return 'http://localhost:3000'
  }
  return import.meta.env.VITE_USER_DOMAIN || 'https://fruitrade.cn'
}

const redirectNow = () => {
  const userDomain = getUserDomain()
  const currentPath = window.location.hash.substring(1) || '/'
  window.location.href = `${userDomain}/#${currentPath}`
}

onMounted(() => {
  const timer = setInterval(() => {
    countdown.value--
    if (countdown.value <= 0) {
      clearInterval(timer)
      redirectNow()
    }
  }, 1000)
})
</script>

<style scoped>
.redirect-container {
  min-height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 20px;
}

.redirect-content {
  background: white;
  padding: 40px;
  border-radius: 16px;
  box-shadow: 0 20px 60px rgba(0,0,0,0.3);
  text-align: center;
  max-width: 500px;
  width: 100%;
}

h2 {
  color: #333;
  margin-bottom: 20px;
  font-size: 28px;
}

p {
  color: #666;
  margin: 10px 0;
  font-size: 16px;
}

.redirect-btn {
  margin-top: 30px;
  padding: 12px 32px;
  background: #409eff;
  color: white;
  border: none;
  border-radius: 8px;
  font-size: 16px;
  cursor: pointer;
  transition: background 0.3s;
}

.redirect-btn:hover {
  background: #66b1ff;
}
</style>