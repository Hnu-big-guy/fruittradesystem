<template>
  <!-- 手机端专属布局 -->
  <div class="mobile-my-layout">
    <!-- 显示当前路由路径用于调试（生产环境可以注释掉） -->
    <!-- <div style="padding: 10px; color: red; font-size: 12px; background: #f5f5f5;">
      当前路由: {{ route.path }} | 是否根路由: {{ isRootRoute }}
    </div> -->
    
    <!-- 根路由或空路径时显示 -->
    <template v-if="showRootLayout">
      <!-- 简化的导航栏 -->
      <nav class="mobile-nav">
        <div class="nav-header">
          <!-- 用户信息 -->
          <div class="user-info-mobile">
            <div class="user-avatar">
              <img :src="userAvatar" alt="用户头像" class="avatar-img">
            </div>
            <div class="user-details">
              <p class="user-name">{{ userName }}</p>
              <p class="user-status" :class="{ 'online': authStore.isLoggedIn, 'offline': !authStore.isLoggedIn }">
                {{ authStore.isLoggedIn ? '在线' : '离线' }}
              </p>
            </div>
          </div>
          
          <!-- 更多按钮 -->
          <div class="more-btn" @click.stop="toggleDropdown">
            <span class="iconfont icon-gengduo"></span>
          </div>
        </div>
        
        <!-- 下拉菜单 -->
        <div v-show="showDropdown" class="dropdown-menu">
          <div class="dropdown-item" @click="navigateTo('Myinfo')">
            <span class="iconfont icon-user"></span>
            <span>个人信息</span>
          </div>
          <div class="dropdown-item" @click="navigateTo('Mypsw')">
            <span class="iconfont icon-lock"></span>
            <span>修改密码</span>
          </div>
          <div class="dropdown-item" @click="navigateTo('Mydiscount')">
            <span class="iconfont icon-discount"></span>
            <span>我的优惠</span>
          </div>
          <div class="dropdown-item" @click="navigateTo('Mycomment')">
            <span class="iconfont icon-comment"></span>
            <span>我的评价</span>
          </div>
          <div class="dropdown-item" @click="navigateTo('Myafter')">
            <span class="iconfont icon-service"></span>
            <span>我的售后</span>
          </div>
          <div class="dropdown-item logout" @click="logout">
            <span class="iconfont icon-logout"></span>
            <span>退出登录</span>
          </div>
        </div>
      </nav>
      
      <!-- 功能卡片区域 -->
      <div class="function-cards">
        <!-- 第一行 -->
        <div class="card-row">
          <div class="function-card" @click="navigateTo('Order')">
            <div class="card-icon">
              <span class="iconfont icon-icon-test2"></span>
            </div>
            <div class="card-text">我的订单</div>
          </div>
          <div class="function-card" @click="navigateTo('Myinventory')">
            <div class="card-icon">
              <span class="iconfont icon-kucun"></span>
            </div>
            <div class="card-text">我的库存</div>
          </div>
          <div class="function-card" @click="navigateTo('Myshop')">
            <div class="card-icon">
              <span class="iconfont icon-dianpu"></span>
            </div>
            <div class="card-text">我的店铺</div>
          </div>
        </div>
        
        <!-- 第二行 -->
        <div class="card-row">
          <div class="function-card" @click="navigateTo('Myaddress')">
            <div class="card-icon">
              <span class="iconfont icon-dingwei"></span>
            </div>
            <div class="card-text">收货地址</div>
          </div>
          <div class="function-card" @click="navigateTo('Myfollow')">
            <div class="card-icon">
              <span class="iconfont icon-fabulous"></span>
            </div>
            <div class="card-text">我的关注</div>
          </div>
          <div class="function-card" @click="navigateTo('Myfavorites')">
            <div class="card-icon">
              <span class="iconfont icon-favorite"></span>
            </div>
            <div class="card-text">我的收藏</div>
          </div>
        </div>
      </div>
      
      <!-- 内容区域 - 显示子路由（根路由时通常为空） -->
      <div class="content-area">
        <router-view></router-view>
      </div>
    </template>
    
    <!-- 子路由时直接显示内容，不显示导航和卡片 -->
    <div v-else class="sub-route-content">
      <!-- 返回按钮 -->
      <div class="back-header">
        <button class="back-btn" @click="goBack">
          <span class="iconfont icon-arrow-left"></span>
          <span class="back-text">返回</span>
        </button>
        <h2 class="page-title">{{ pageTitle }}</h2>
      </div>
      
      <div class="mobile-page-content">
        <router-view></router-view>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted, onUnmounted, watch } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import pitaya from '@/assets/img/pitaya.png'
import { useAuthStore } from '@/stores/authStore'
import { ElMessageBox } from 'element-plus'

const route = useRoute()
const router = useRouter()
const authStore = useAuthStore()
const showDropdown = ref(false)

// 检查是否在根路由
const isRootRoute = computed(() => {
  const path = route.path
  // 检查路径是否是 /my 或 /my/ 结尾，且没有后续路径
  return path === '/my' || path === '/my/' || 
         (path.startsWith('/my') && path.split('/').filter(Boolean).length === 1)
})

// 是否显示根路由布局 - 根路由时显示
const showRootLayout = computed(() => {
  return isRootRoute.value
})

// 获取页面标题
const pageTitle = computed(() => {
  const titleMap = {
    'Myinfo': '个人信息',
    'Mydiscount': '我的优惠',
    'Mypsw': '修改密码',
    'Myshop': '我的店铺',
    'Myafter': '我的售后',
    'Mycomment': '我的评价',
    'Myfollow': '我的关注',
    'Myfavorites': '我的收藏',
    'Myaddress': '收货地址'
  }
  return titleMap[route.name] || '个人中心'
})

// 用户头像
const userAvatar = computed(() => {
  return authStore.userInfo?.avatar || pitaya
})

// 用户名
const userName = computed(() => {
  if (!authStore.isLoggedIn) {
    return '未登录'
  }
  return authStore.userInfo?.username || authStore.userInfo?.name || '用户'
})

// 切换下拉菜单
const toggleDropdown = () => {
  showDropdown.value = !showDropdown.value
}

// 点击外部关闭下拉菜单
const handleClickOutside = (event) => {
  const nav = document.querySelector('.mobile-nav')
  if (nav && !nav.contains(event.target)) {
    showDropdown.value = false
  }
}

// 导航到指定页面
const navigateTo = (routeName) => {
  showDropdown.value = false
  
  // 处理特殊路由
  if (routeName === 'Order') {
    router.push('/page/order')
    return
  } else if (routeName === 'Myinventory') {
    router.push('/inventory')
    return
  }
  
  // 导航到子路由
  router.push({ name: routeName })
}

// 返回上一页
const goBack = () => {
  // 如果是从其他页面跳转到子路由的，返回上一页
  // 否则返回个人中心首页
  if (window.history.length > 1) {
    router.go(-1)
  } else {
    router.push('/my')
  }
}

// 退出登录
const logout = async () => {
  try {
    await ElMessageBox.confirm('确定要退出登录吗？', '提示', {
      type: 'warning',
      confirmButtonText: '确定',
      cancelButtonText: '取消'
    })
    authStore.clearUser()
    router.replace('/')
    if (window.history && window.history.pushState) {
      window.history.pushState(null, '', '/')
      window.history.replaceState(null, '', '/')
    }
  } catch {
    // 用户取消操作
  }
}

// 监听路由变化，关闭下拉菜单
watch(() => route.path, () => {
  showDropdown.value = false
})

// 监听点击外部事件
onMounted(() => {
  document.addEventListener('click', handleClickOutside)
  // 确保下拉菜单不会在页面滚动时保持显示
  window.addEventListener('scroll', () => {
    showDropdown.value = false
  })
})

onUnmounted(() => {
  document.removeEventListener('click', handleClickOutside)
  window.removeEventListener('scroll', () => {
    showDropdown.value = false
  })
})
</script>

<style scoped>
.mobile-my-layout {
  min-height: 100vh;
  background-color: var(--bg-main, #f5f7fa);
  padding-top: env(safe-area-inset-top);
  padding-bottom: env(safe-area-inset-bottom);
}

/* 手机端导航栏 */
.mobile-nav {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  background: var(--bg-card, #ffffff);
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08);
  z-index: 1000;
  padding-top: env(safe-area-inset-top);
}

.nav-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 12px 16px;
  border-bottom: 1px solid var(--border-color, #f0f0f0);
}

.user-info-mobile {
  display: flex;
  align-items: center;
  flex: 1;
}

.user-avatar {
  width: 40px;
  height: 40px;
  border-radius: 50%;
  overflow: hidden;
  border: 2px solid var(--primary-color, #27ba9b);
  margin-right: 12px;
  flex-shrink: 0;
}

.avatar-img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.user-details {
  display: flex;
  flex-direction: column;
  flex: 1;
  min-width: 0; /* 防止文本溢出 */
}

.user-name {
  font-size: 16px;
  font-weight: 600;
  color: var(--text-primary, #333333);
  margin: 0 0 2px 0;
  line-height: 1.2;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.user-status {
  font-size: 12px;
  margin: 0;
  line-height: 1.2;
}

.user-status.online {
  color: var(--success-color, #52c41a);
}

.user-status.offline {
  color: var(--text-tertiary, #999999);
}

.more-btn {
  width: 40px;
  height: 40px;
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 8px;
  background: var(--bg-hover, rgba(39, 186, 155, 0.05));
  cursor: pointer;
  flex-shrink: 0;
  margin-left: 10px;
}

.more-btn .iconfont {
  font-size: 24px;
  color: var(--text-secondary, #666666);
}

/* 下拉菜单 */
.dropdown-menu {
  position: absolute;
  top: calc(100% + 4px);
  right: 16px;
  width: 160px;
  background: var(--bg-card, #ffffff);
  border-radius: 8px;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.15);
  overflow: hidden;
  z-index: 1001;
  border: 1px solid var(--border-color, #f0f0f0);
}

.dropdown-item {
  display: flex;
  align-items: center;
  padding: 12px 16px;
  font-size: 14px;
  color: var(--text-primary, #333333);
  cursor: pointer;
  transition: background-color 0.2s;
  border-bottom: 1px solid var(--border-color, #f0f0f0);
}

.dropdown-item:last-child {
  border-bottom: none;
}

.dropdown-item:hover {
  background-color: var(--bg-hover, rgba(39, 186, 155, 0.05));
}

.dropdown-item .iconfont {
  font-size: 18px;
  margin-right: 10px;
  color: var(--primary-color, #27ba9b);
}

.dropdown-item.logout .iconfont {
  color: #ff4d4f;
}

.dropdown-item.logout:hover {
  background-color: rgba(255, 77, 79, 0.05);
}

/* 功能卡片区域 */
.function-cards {
  margin-top: calc(60px + env(safe-area-inset-top)); /* 导航栏高度 + 安全区域 */
  padding: 20px 16px;
}

.card-row {
  display: flex;
  justify-content: space-between;
  margin-bottom: 20px;
}

.function-card {
  flex: 1;
  margin: 0 8px;
  background: var(--bg-card, #ffffff);
  border-radius: 12px;
  padding: 16px;
  display: flex;
  flex-direction: column;
  align-items: center;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
  cursor: pointer;
  transition: all 0.3s;
  border: 1px solid var(--border-color, #f0f0f0);
}

.function-card:first-child {
  margin-left: 0;
}

.function-card:last-child {
  margin-right: 0;
}

.function-card:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}

.card-icon {
  width: 48px;
  height: 48px;
  border-radius: 50%;
  background: linear-gradient(135deg, var(--primary-color, #27ba9b), var(--primary-light, #2ed9b8));
  display: flex;
  align-items: center;
  justify-content: center;
  margin-bottom: 10px;
}

.card-icon .iconfont {
  font-size: 24px;
  color: white;
}

.card-text {
  font-size: 14px;
  font-weight: 500;
  color: var(--text-primary, #333333);
  text-align: center;
}

/* 内容区域 */
.content-area {
  padding: 0 16px 20px;
}

/* 子路由内容 */
.sub-route-content {
  min-height: 100vh;
  background: var(--bg-card, #ffffff);
  padding-top: env(safe-area-inset-top);
}

/* 返回按钮头部 */
.back-header {
  position: sticky;
  top: 0;
  left: 0;
  right: 0;
  background: var(--bg-card, #ffffff);
  padding: 12px 16px;
  display: flex;
  align-items: center;
  border-bottom: 1px solid var(--border-color, #f0f0f0);
  z-index: 100;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.05);
}

.back-btn {
  display: flex;
  align-items: center;
  padding: 8px 12px;
  background: transparent;
  border: none;
  color: var(--text-primary, #333333);
  font-size: 14px;
  cursor: pointer;
  border-radius: 6px;
  transition: background-color 0.2s;
  flex-shrink: 0;
}

.back-btn:hover {
  background-color: var(--bg-hover, rgba(39, 186, 155, 0.05));
}

.back-btn .iconfont {
  font-size: 18px;
  margin-right: 6px;
}

.back-text {
  font-weight: 500;
}

.page-title {
  margin: 0;
  margin-left: 16px;
  font-size: 18px;
  font-weight: 600;
  color: var(--text-primary, #333333);
  flex: 1;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.mobile-page-content {
  padding: 16px;
  min-height: calc(100vh - 60px - env(safe-area-inset-top));
}

/* 响应式设计 */
@media (min-width: 769px) {
  .mobile-my-layout {
    display: none;
  }
}

@media (max-width: 768px) {
  .mobile-my-layout {
    display: block;
  }
}

/* 安全区域适配 */
@supports (padding: max(0px)) {
  .mobile-nav {
    padding-left: max(16px, env(safe-area-inset-left));
    padding-right: max(16px, env(safe-area-inset-right));
  }
  
  .function-cards,
  .content-area,
  .back-header,
  .mobile-page-content {
    padding-left: max(16px, env(safe-area-inset-left));
    padding-right: max(16px, env(safe-area-inset-right));
  }
}

/* 小屏幕手机适配 */
@media (max-width: 375px) {
  .user-name {
    font-size: 15px;
  }
  
  .card-icon {
    width: 42px;
    height: 42px;
  }
  
  .card-icon .iconfont {
    font-size: 20px;
  }
  
  .card-text {
    font-size: 13px;
  }
  
  .function-card {
    padding: 12px;
  }
  
  .dropdown-menu {
    width: 140px;
  }
  
  .dropdown-item {
    padding: 10px 12px;
    font-size: 13px;
  }
}
</style>