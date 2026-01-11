<template>
  <div class="not-found-container">
    <div class="not-found-content">
      <h1>404</h1>
      <h2>页面未找到</h2>
      <p>您访问的页面不存在或已被移除</p>
      
      <div class="actions">
        <button @click="goHome" class="home-btn">返回首页</button>
        <button v-if="shouldRedirectToAdmin" @click="redirectToAdmin" class="admin-btn">
          前往管理后台
        </button>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { computed } from 'vue'
import { useRouter } from 'vue-router'
import { isAdminRoute } from '@/router/user-routes'

const router = useRouter()

// 判断当前路径是否属于管理员系统
const shouldRedirectToAdmin = computed(() => {
  const path = window.location.hash.substring(1) || '/'
  return isAdminRoute(path)
})

const goHome = () => {
  router.push('/')
}

const redirectToAdmin = () => {
  const adminDomain = import.meta.env.VITE_ADMIN_DOMAIN || 'https://admin.fruitrade.cn'
  const currentPath = window.location.hash.substring(1) || '/'
  window.location.href = `${adminDomain}/#${currentPath}`
}
</script>

<style scoped>
.not-found-container {
  min-height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 20px;
}

.not-found-content {
  background: white;
  padding: 60px 40px;
  border-radius: 20px;
  box-shadow: 0 20px 60px rgba(0,0,0,0.3);
  text-align: center;
  max-width: 500px;
  width: 100%;
}

h1 {
  font-size: 120px;
  color: #667eea;
  margin: 0;
  line-height: 1;
}

h2 {
  font-size: 32px;
  color: #333;
  margin: 20px 0;
}

p {
  color: #666;
  font-size: 18px;
  margin-bottom: 40px;
}

.actions {
  display: flex;
  gap: 20px;
  justify-content: center;
}

.home-btn, .admin-btn {
  padding: 12px 32px;
  border: none;
  border-radius: 8px;
  font-size: 16px;
  cursor: pointer;
  transition: all 0.3s;
}

.home-btn {
  background: #409eff;
  color: white;
}

.home-btn:hover {
  background: #66b1ff;
}

.admin-btn {
  background: #f0f0f0;
  color: #333;
  border: 1px solid #ddd;
}

.admin-btn:hover {
  background: #e0e0e0;
}
</style>