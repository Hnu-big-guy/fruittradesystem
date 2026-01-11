<template>
  <!-- PC端布局 -->
  <div class="pc-layout" v-if="!isMobile">
    <Mynav />
    
    <div class="layout-container">
      <div class="content-wrapper">
        <Myside />
        
        <main class="main-content">
          <router-view></router-view>
        </main>
      </div>
    </div>
  </div>
  
  <!-- 手机端布局 -->
  <MyMobileLayout v-else />
  
  <!-- 手机底部导航 -->
  <MobileBottomNav v-if="isMobile" />
</template>

<script setup>
import { ref, onMounted, onUnmounted, watch } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import Mynav from './Mynav.vue'
import Myside from './Myside.vue'
import MyMobileLayout from './MyMobileLayout.vue'
import MobileBottomNav from '@/components/layout/MobileBottomNav.vue'

const route = useRoute()
const router = useRouter()
const isMobile = ref(false)

// 检查是否为移动端
const checkMobile = () => {
  isMobile.value = window.innerWidth <= 768
}

// PC端：如果访问根路由且没有子路由，重定向到 Myinfo
const handlePCRedirect = () => {
  if (!isMobile.value) {
    // 检查当前路径是否是 /my 根路径
    if (route.path === '/my' || route.path === '/my/') {
      // 只在PC端重定向到 info 页面
      router.replace({ name: 'Myinfo' })
    }
  }
}

onMounted(() => {
  checkMobile()
  window.addEventListener('resize', checkMobile)
  
  // 初始检查重定向
  handlePCRedirect()
})

onUnmounted(() => {
  window.removeEventListener('resize', checkMobile)
})

// 监听路由变化
watch(() => route.path, () => {
  handlePCRedirect()
})
</script>

<style scoped>
.pc-layout {
  min-height: 100vh;
  background-color: var(--bg-main, #f5f7fa);
  padding-top: 80px;
}

.layout-container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px;
}

.content-wrapper {
  position: relative;
  min-height: calc(100vh - 140px);
}

.main-content {
  margin-top: 40px;
  margin-left: 240px;
  padding: 30px;
  background: var(--bg-card, #ffffff);
  border-radius: 12px;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
  min-height: 600px;
}

@media (max-width: 992px) {
  .layout-container {
    padding: 0 15px;
  }
  
  .main-content {
    margin-top: 20px;
  }
}

@media (max-width: 768px) {
  .pc-layout {
    display: none;
  }
}
</style>