<template>
  <nav class="top-nav">
    <div class="nav-container">

      <!-- 用户信息 -->
      <div class="user-info">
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

      <!-- 搜索框 -->
      <div class="nav-search">
        <Searchbox v-model="searchKeyword" @search="handleSearch" />
      </div>

      <!-- 主要功能菜单 -->
      <div class="nav-menu">
        <ul class="menu-list">
          <li class="menu-item">
            <router-link to="/home" class="menu-link">
              <span class="iconfont icon-shouye menu-icon"></span>
              <span class="menu-text">返回商城</span>
            </router-link>
          </li>
          <li class="menu-item">
            <router-link to="/inventory" class="menu-link">
              <span class="iconfont icon-kucun menu-icon"></span>
              <span class="menu-text">我的库存</span>
            </router-link>
          </li>
          <li class="menu-item">
            <router-link to="/page/order" class="menu-link">
              <span class="iconfont icon-icon-test2 menu-icon"></span>
              <span class="menu-text">我的订单</span>
            </router-link>
          </li>
          <li class="menu-item">
            <a href="javascript:;" @click="logout" class="menu-link logout-link">
              <span class="iconfont icon-reduce-btn-fill menu-icon"></span>
              <span class="menu-text">退出登录</span>
            </a>
          </li>
        </ul>
      </div>

      <!-- 主题切换 -->
      <div class="theme-toggle">
        <Themetoggle />
      </div>
    </div>
  </nav>
</template>

<script setup>
import { ref, computed } from 'vue'
import { useRouter } from 'vue-router'
import pitaya from '@/assets/img/pitaya.png'
import Themetoggle from '@/components/common/Themetoggle.vue'
import Searchbox from '@/components/common/Searchbox.vue'
import { useAuthStore } from '@/stores/authStore'
import { ElMessageBox } from 'element-plus'

const router = useRouter()
const authStore = useAuthStore()
const searchKeyword = ref('')

const userAvatar = computed(() => {
  return authStore.userInfo?.avatar || pitaya
})

const userName = computed(() => {
  if (!authStore.isLoggedIn) {
    return '未登录'
  }
  return authStore.userInfo?.username || authStore.userInfo?.name || '用户'
})

const handleSearch = () => {
  if (searchKeyword.value.trim()) {
    console.log('搜索商品:', searchKeyword.value)
  }
}

const logout = async () => {
  try {
    await ElMessageBox.confirm('确定要退出登录吗？', '提示', {
      type: 'warning',
      confirmButtonText: '残忍离开',
      cancelButtonText: '再逛一会',
      confirmButtonClass: 'el-button--danger'
    })
    authStore.clearUser()
    router.replace('/welcome')
    if (window.history && window.history.pushState) {
      window.history.pushState(null, '', '/')
      window.history.replaceState(null, '', '/')
    }
  } catch {
    // 用户取消操作
  }
}
</script>

<style scoped>
.top-nav {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  height: 80px;
  background: var(--bg-card, #ffffff);
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08);
  z-index: 1000;
  border-bottom: 1px solid var(--border-color, #f0f0f0);
}

.nav-container {
  max-width: 1200px;
  height: 100%;
  margin: 0 auto;
  padding: 0 20px;
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.nav-brand {
  flex: 0 0 auto;
}

.brand-link {
  display: flex;
  align-items: center;
  text-decoration: none;
  color: var(--text-primary, #333333);
  font-weight: 600;
  font-size: 16px;
  transition: color 0.2s;
}

.brand-link:hover {
  color: var(--primary-color, #27ba9b);
}

.nav-icon {
  font-size: 20px;
  margin-right: 8px;
}

.user-info {
  flex: 0 0 auto;
  display: flex;
  align-items: center;
  margin: 0 20px;
}

.user-avatar {
  width: 45px;
  height: 45px;
  border-radius: 50%;
  overflow: hidden;
  border: 2px solid var(--primary-color, #27ba9b);
  margin-right: 12px;
}

.avatar-img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.user-details {
  display: flex;
  flex-direction: column;
}

.user-name {
  font-size: 15px;
  font-weight: 600;
  color: var(--text-primary, #333333);
  margin: 0 0 2px 0;
  line-height: 1.2;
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

.nav-search {
  flex: 1;
  max-width: 400px;
  margin: 0 20px;
}

.nav-menu {
  flex: 0 0 auto;
}

.menu-list {
  display: flex;
  align-items: center;
  list-style: none;
  margin: 0;
  padding: 0;
  gap: 15px;
}

.menu-item {
  margin: 0;
}

.menu-link {
  display: flex;
  align-items: center;
  padding: 8px 12px;
  text-decoration: none;
  color: var(--text-secondary, #666666);
  font-size: 14px;
  font-weight: 500;
  border-radius: 6px;
  transition: all 0.2s;
  cursor: pointer;
}

.menu-link:hover {
  background: var(--bg-hover, rgba(39, 186, 155, 0.05));
  color: var(--primary-color, #27ba9b);
}

.menu-link.logout-link:hover {
  background: rgba(255, 77, 79, 0.05);
  color: #ff4d4f;
}

.menu-icon {
  font-size: 18px;
  margin-right: 6px;
}

.menu-text {
  white-space: nowrap;
}

.theme-toggle {
  margin-left: 15px;
}

@media (max-width: 992px) {
  .nav-container {
    padding: 0 15px;
  }
  
  .nav-search {
    max-width: 300px;
  }
}

@media (max-width: 768px) {
  .top-nav {
    height: 70px;
  }
  
  .nav-container {
    flex-wrap: wrap;
    padding: 0 10px;
  }
  
  .user-name {
    font-size: 14px;
  }
  
  .menu-text {
    display: none;
  }
  
  .menu-icon {
    margin-right: 0;
    font-size: 20px;
  }
  
  .menu-link {
    padding: 8px;
  }
}
</style>