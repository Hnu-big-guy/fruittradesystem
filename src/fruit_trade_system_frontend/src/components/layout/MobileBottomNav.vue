<template>
  <!-- 移动端底部菜单栏 -->
  <div class="mobile-bottom-nav" v-if="isMobile">
    <div class="nav-item" :class="{ active: activeTab === 'home' }" @click="goToHome">
      <span class="nav-icon iconfont icon-shouye"></span>
      <span class="nav-text">商城</span>
    </div>
    <div class="nav-item" :class="{ active: activeTab === 'cart' }" @click="goToCart">
      <span class="nav-icon iconfont icon-caigou-xianxing"></span>
      <span class="nav-text">购物车</span>
    </div>
    <div class="nav-item" :class="{ active: activeTab === 'sell' }" @click="handleSellClick">
      <span class="nav-icon iconfont icon-teaching"></span>
      <span class="nav-text">出售</span>
    </div>
    <div class="nav-item" :class="{ active: activeTab === 'my' }" @click="goToMy">
      <span class="nav-icon iconfont icon-customer-management"></span>
      <span class="nav-text">我的</span>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted, onUnmounted } from 'vue'
import { useRouter } from 'vue-router'
import { useAuthStore } from '@/stores/authStore'
import { userApi } from '@/apis/user'
import { ElMessage, ElMessageBox } from 'element-plus'

const router = useRouter()
const authStore = useAuthStore()

// 判断是否是移动端
const isMobile = ref(window.innerWidth <= 768)

// 监听窗口大小变化
const handleResize = () => {
  isMobile.value = window.innerWidth <= 768
}

// 当前激活的底部菜单项
const activeTab = ref('home')

// 监听路由变化，更新激活状态
import { watch } from 'vue'
import { useRoute } from 'vue-router'

const route = useRoute()

// 根据当前路由设置激活状态
const updateActiveTab = () => {
  const path = route.path
  
  if (path === '/home' || path === '/') {
    activeTab.value = 'home'
  } else if (path.includes('/cart')) {
    activeTab.value = 'cart'
  } else if (path === '/sell') {
    activeTab.value = 'sell'
  } else if (path.includes('/my')) {
    activeTab.value = 'my'
  }
}

// 底部菜单功能
const goToHome = () => {
  activeTab.value = 'home'
  if (route.path !== '/home') {
    router.push('/home')
  } else {
    // 如果已经在首页，滚动到顶部
    window.scrollTo({
      top: 0,
      behavior: 'smooth'
    })
  }
}

const goToCart = () => {
  activeTab.value = 'cart'
  router.push('/page/cart')
}

const goToMy = () => {
  activeTab.value = 'my'
  router.push('/my')
}

// 处理出售按钮点击
const handleSellClick = async () => {
  activeTab.value = 'sell'
  
  // 检查是否登录
  if (!authStore.isLoggedIn) {
    ElMessage.warning('请先登录')
    // 可以跳转到登录页面
    router.push('/login')
    return
  }
  
  try {
    // 获取用户的认证状态
    const response = await userApi.getVertifyStatus()
    
    if (response.code === 1 && response.data) {
      const { licenseStatus, rejectReason } = response.data
      
      // 检查营业执照审核状态
      if (licenseStatus === 2) {
        // 审核通过，跳转到出售页面
        router.push('/sell')
      } else {
        // 根据不同的状态给出不同的提示
        let message = ''
        let title = '店铺申请未通过'
        
        switch (licenseStatus) {
          case 0:
            message = '您尚未提交店铺申请，请先提交申请才能进行出售操作。'
            title = '未提交店铺申请'
            break
          case 1:
            message = '您的店铺申请正在审核中，请耐心等待审核结果。'
            title = '审核中'
            break
          case 3:
            message = `您的店铺申请已被拒绝${rejectReason ? `，拒绝原因：${rejectReason}` : ''}。请重新提交申请。`
            title = '审核被拒绝'
            break
          default:
            message = '您的店铺申请状态异常，请联系客服处理。'
            title = '状态异常'
        }
        
        // 显示提示对话框
        ElMessageBox.confirm(
          message,
          title,
          {
            confirmButtonText: '前往个人中心',
            cancelButtonText: '取消',
            type: 'warning',
            showClose: false,
            closeOnClickModal: false
          }
        ).then(() => {
          // 用户点击确定，跳转到个人中心页面
          router.push('/my/shop')
        }).catch(() => {
          // 用户点击取消，不做任何操作
        })
      }
    } else {
      ElMessage.error('获取店铺状态失败，请稍后重试')
    }
  } catch (error) {
    console.error('获取店铺状态失败:', error)
    ElMessage.error('获取店铺状态失败，请检查网络连接')
  }
}

// 生命周期
onMounted(() => {
  // 添加窗口大小变化监听
  window.addEventListener('resize', handleResize)
  
  // 初始更新激活状态
  updateActiveTab()
  
  // 监听路由变化
  watch(() => route.path, () => {
    updateActiveTab()
  })
})

onUnmounted(() => {
  // 移除窗口大小变化监听
  window.removeEventListener('resize', handleResize)
})
</script>

<style scoped>
/* 移动端底部菜单栏样式 */
.mobile-bottom-nav {
  position: fixed;
  bottom: 0;
  left: 0;
  right: 0;
  height: 60px;
  background: white;
  display: flex;
  align-items: center;
  justify-content: space-around;
  border-top: 1px solid rgba(0, 0, 0, 0.1);
  z-index: 999;
  box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.05);
  display: none; /* 默认隐藏，在媒体查询中显示 */
}

.nav-item {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  flex: 1;
  height: 100%;
  cursor: pointer;
  transition: all 0.3s ease;
}

.nav-item.active {
  color: #27ba9b;
}

.nav-item.active .nav-icon {
  color: #27ba9b;
}

.nav-icon {
  font-size: 22px;
  margin-bottom: 4px;
  color: #666;
  transition: all 0.3s ease;
}

.nav-text {
  font-size: 12px;
  color: #666;
  transition: all 0.3s ease;
}

.nav-item.active .nav-text {
  color: #27ba9b;
  font-weight: 500;
}

.nav-item:hover {
  background-color: rgba(39, 186, 155, 0.05);
}

/* 移动端显示 */
@media (max-width: 768px) {
  .mobile-bottom-nav {
    display: flex;
  }
}
</style>