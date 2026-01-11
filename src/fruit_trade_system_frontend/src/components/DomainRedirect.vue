<!-- src/components/DomainRedirect.vue (新建) -->
<template>
  <div v-if="showRedirect" class="domain-redirect">
    <div class="redirect-card">
      <h3>🔄 正在跳转...</h3>
      <p>检测到您在 {{ currentDomain }} 访问了 {{ targetType }} 页面</p>
      <p>正在跳转到 {{ targetDomain }}</p>
      <div class="progress-bar">
        <div class="progress" :style="{ width: `${progress}%` }"></div>
      </div>
      <p class="countdown">{{ countdown }}秒后自动跳转</p>
      <div class="actions">
        <button @click="redirectNow" class="btn-primary">立即跳转</button>
        <button @click="stayHere" class="btn-secondary">留在此处</button>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted, onUnmounted, computed } from 'vue'
import { useRouter } from 'vue-router'
import { getEnvironmentConfig } from '@/utils/envConfig'

const router = useRouter()
const showRedirect = ref(false)
const countdown = ref(5)
const progress = ref(0)
const targetType = ref('')
const currentDomain = ref('')
const targetDomain = ref('')

let timer: number | null = null

const config = getEnvironmentConfig()

const checkRedirect = () => {
  const currentPath = router.currentRoute.value.path
  const isAdminPath = currentPath.startsWith('/admin') || currentPath === '/admin-login'
  
  // 检查是否需要重定向
  if (isAdminPath && !config.isAdmin) {
    // 用户域名访问管理页面
    targetType.value = '管理'
    currentDomain.value = config.currentDomain
    targetDomain.value = config.adminBaseUrl
    showRedirect.value = true
    return true
  } else if (!isAdminPath && config.isAdmin && currentPath !== '/') {
    // 管理域名访问用户页面（可选）
    targetType.value = '用户'
    currentDomain.value = config.currentDomain
    targetDomain.value = config.userBaseUrl
    showRedirect.value = true
    return true
  }
  
  return false
}

const startCountdown = () => {
  progress.value = 0
  const interval = 100 // 100ms更新一次
  const totalTime = countdown.value * 1000
  const increment = 100 / (totalTime / interval)
  
  timer = window.setInterval(() => {
    countdown.value -= 0.1
    progress.value += increment
    
    if (countdown.value <= 0) {
      redirectNow()
    }
  }, interval)
}

const redirectNow = () => {
  if (timer) {
    clearInterval(timer)
  }
  
  const currentPath = router.currentRoute.value.fullPath
  if (targetType.value === '管理') {
    window.location.href = `${config.adminBaseUrl}${currentPath}`
  } else {
    window.location.href = `${config.userBaseUrl}${currentPath}`
  }
}

const stayHere = () => {
  if (timer) {
    clearInterval(timer)
    timer = null
  }
  showRedirect.value = false
  countdown.value = 5
  progress.value = 0
}

onMounted(() => {
  // 只在生产环境或需要的时候显示
  if (import.meta.env.PROD) {
    const needsRedirect = checkRedirect()
    if (needsRedirect) {
      startCountdown()
    }
  }
})

onUnmounted(() => {
  if (timer) {
    clearInterval(timer)
  }
})
</script>

<style scoped>
.domain-redirect {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: rgba(0, 0, 0, 0.7);
  display: flex;
  justify-content: center;
  align-items: center;
  z-index: 9999;
}

.redirect-card {
  background: white;
  padding: 2rem;
  border-radius: 12px;
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
  text-align: center;
  max-width: 400px;
  width: 90%;
}

h3 {
  color: #409eff;
  margin-bottom: 1rem;
}

p {
  margin: 0.5rem 0;
  color: #666;
}

.progress-bar {
  height: 6px;
  background: #e4e7ed;
  border-radius: 3px;
  margin: 1.5rem 0;
  overflow: hidden;
}

.progress {
  height: 100%;
  background: linear-gradient(90deg, #409eff, #67c23a);
  transition: width 0.1s linear;
}

.countdown {
  font-size: 0.9rem;
  color: #909399;
}

.actions {
  margin-top: 1.5rem;
  display: flex;
  gap: 1rem;
  justify-content: center;
}

.btn-primary, .btn-secondary {
  padding: 0.5rem 1.5rem;
  border: none;
  border-radius: 6px;
  cursor: pointer;
  font-weight: 500;
  transition: all 0.3s;
}

.btn-primary {
  background: #409eff;
  color: white;
}

.btn-primary:hover {
  background: #66b1ff;
}

.btn-secondary {
  background: #f2f6fc;
  color: #606266;
}

.btn-secondary:hover {
  background: #e4e7ed;
}
</style>