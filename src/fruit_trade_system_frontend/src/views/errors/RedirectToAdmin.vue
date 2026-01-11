<template>
  <div class="redirect-container">
    <div class="redirect-content">
      <h2>🚀 跳转到管理后台</h2>
      <p>当前页面位于用户网站，将自动跳转到管理后台</p>
      <p v-if="countdown > 0">{{ countdown }}秒后自动跳转</p>
      <button @click="redirectNow" class="redirect-btn">立即跳转</button>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'

const countdown = ref(3)

const getAdminDomain = () => {
  if (import.meta.env.DEV) {
    return 'http://localhost:3001'
  }
  return import.meta.env.VITE_ADMIN_DOMAIN || 'https://admin.fruitrade.cn'
}

const redirectNow = () => {
  const adminDomain = getAdminDomain()
  const currentPath = window.location.hash.substring(1) || '/admin-login'
  window.location.href = `${adminDomain}/#${currentPath}`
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