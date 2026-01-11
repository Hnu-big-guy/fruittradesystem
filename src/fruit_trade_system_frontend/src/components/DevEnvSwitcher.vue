<template>
  <div v-if="isDevelopment" class="dev-switcher">
    <div class="switcher-badge" @click="togglePanel">
      <span>🔧 开发模式</span>
      <span class="current-mode">{{ currentMode }}</span>
    </div>
    
    <div v-if="showPanel" class="switcher-panel">
      <h4>环境切换</h4>
      <div class="mode-buttons">
        <button 
          @click="switchToUser" 
          :class="{ active: !isAdminPort }"
          class="mode-btn"
        >
          用户端 (3000)
        </button>
        <button 
          @click="switchToAdmin" 
          :class="{ active: isAdminPort }"
          class="mode-btn"
        >
          管理端 (3001)
        </button>
      </div>
      
      <div class="quick-links">
        <h5>快速访问：</h5>
        <a :href="userBaseUrl" target="_blank">用户首页</a>
        <a :href="`${adminBaseUrl}/#/admin`" target="_blank">管理后台</a>
        <a :href="`${adminBaseUrl}/#/admin-login`" target="_blank">管理员登录</a>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted } from 'vue'

const showPanel = ref(false)
const isDevelopment = import.meta.env.DEV

const currentPort = computed(() => window.location.port || '80')
const isAdminPort = computed(() => currentPort.value === '3001')

const currentMode = computed(() => 
  isAdminPort.value ? '管理端' : '用户端'
)

const userBaseUrl = 'http://localhost:3000'
const adminBaseUrl = 'http://localhost:3001'

const switchToUser = () => {
  const path = window.location.hash || window.location.pathname
  window.location.href = `${userBaseUrl}${path}`
}

const switchToAdmin = () => {
  const path = window.location.hash || window.location.pathname
  window.location.href = `${adminBaseUrl}${path}`
}

const togglePanel = () => {
  showPanel.value = !showPanel.value
}

// 按ESC关闭面板
onMounted(() => {
  document.addEventListener('keydown', (e) => {
    if (e.key === 'Escape') {
      showPanel.value = false
    }
  })
})
</script>

<style scoped>
.dev-switcher {
  position: fixed;
  bottom: 20px;
  right: 20px;
  z-index: 9999;
  font-family: monospace;
}

.switcher-badge {
  background: #333;
  color: white;
  padding: 8px 12px;
  border-radius: 20px;
  cursor: pointer;
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 12px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.3);
  transition: all 0.3s;
}

.switcher-badge:hover {
  background: #444;
  transform: translateY(-2px);
}

.current-mode {
  background: #409eff;
  padding: 2px 8px;
  border-radius: 10px;
  font-weight: bold;
}

.switcher-panel {
  position: absolute;
  bottom: 50px;
  right: 0;
  background: white;
  border-radius: 8px;
  box-shadow: 0 4px 16px rgba(0,0,0,0.2);
  padding: 16px;
  min-width: 200px;
}

h4, h5 {
  margin: 0 0 8px 0;
  color: #333;
}

.mode-buttons {
  display: flex;
  flex-direction: column;
  gap: 8px;
  margin-bottom: 12px;
}

.mode-btn {
  padding: 8px 12px;
  border: 1px solid #ddd;
  border-radius: 4px;
  background: #f5f5f5;
  cursor: pointer;
  transition: all 0.2s;
}

.mode-btn:hover {
  background: #e8e8e8;
}

.mode-btn.active {
  background: #409eff;
  color: white;
  border-color: #409eff;
}

.quick-links {
  display: flex;
  flex-direction: column;
  gap: 6px;
}

.quick-links a {
  color: #409eff;
  text-decoration: none;
  font-size: 12px;
  padding: 4px 8px;
  border-radius: 4px;
}

.quick-links a:hover {
  background: #f0f7ff;
}
</style>