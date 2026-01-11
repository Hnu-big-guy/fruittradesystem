<template>
  <div class="not-found-container">
    <div class="not-found-content">
      <h1>404</h1>
      <h2>页面未找到</h2>
      <p>您访问的管理页面不存在或无权访问</p>
      
      <div class="actions">
        <button @click="goAdminHome" class="home-btn">返回管理后台</button>
        <button v-if="shouldRedirectToUser" @click="redirectToUser" class="user-btn">
          前往用户网站
        </button>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { computed } from 'vue'
import { useRouter } from 'vue-router'
import { isUserRoute } from '@/router/admin-routes'

const router = useRouter()

// 判断当前路径是否属于用户系统
const shouldRedirectToUser = computed(() => {
  const path = window.location.hash.substring(1) || '/'
  return isUserRoute(path)
})

const goAdminHome = () => {
  router.push('/admin')
}

const redirectToUser = () => {
  const userDomain = import.meta.env.VITE_USER_DOMAIN || 'https://fruitrade.cn'
  const currentPath = window.location.hash.substring(1) || '/'
  window.location.href = `${userDomain}/#${currentPath}`
}
</script>

<style scoped>
/* 样式与UserNotFound.vue类似，可以调整颜色为管理后台风格 */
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
  color: #f5576c;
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

.home-btn, .user-btn {
  padding: 12px 32px;
  border: none;
  border-radius: 8px;
  font-size: 16px;
  cursor: pointer;
  transition: all 0.3s;
}

.home-btn {
  background: #f5576c;
  color: white;
}

.home-btn:hover {
  background: #ff7b8f;
}

.user-btn {
  background: #f0f0f0;
  color: #333;
  border: 1px solid #ddd;
}

.user-btn:hover {
  background: #e0e0e0;
}
</style>