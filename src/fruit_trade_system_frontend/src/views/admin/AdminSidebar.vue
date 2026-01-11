<template>
  <div class="admin-sidebar">
    <!-- 管理员信息 -->
    <div class="admin-info">
      <div class="admin-avatar">
        <img :src="adminInfo.avatar" alt="管理员头像">
      </div>
      <div class="admin-details">
        <h3>{{ adminInfo.name }}</h3>
        <p>{{ adminInfo.role }}</p>
      </div>
    </div>

    <!-- 菜单项 -->
    <nav class="sidebar-nav">
      <router-link 
        to="/admin" 
        class="nav-item"
        :class="{ active: $route.path === '/admin' }"
        exact
      >
        <i class="fas fa-home"></i>
        <span>控制台</span>
      </router-link>
      <router-link 
        to="/admin/users" 
        class="nav-item"
        :class="{ active: $route.path === '/admin/users' }"
      >
        <i class="fas fa-users"></i>
        <span>用户账户</span>
      </router-link>
      
      <router-link 
        to="/admin/aftersales" 
        class="nav-item"
        :class="{ active: $route.path === '/admin/aftersales' }"
      >
        <i class="fas fa-headset"></i>
        <span>售后处理</span>
      </router-link>
      <router-link 
        to="/admin/shop-apply" 
        class="nav-item"
        :class="{ active: $route.path.startsWith('/admin/shop-apply') }"
      >
        <i class="fas fa-store"></i>
        <span>店铺申请</span>
      </router-link>
      <div class="nav-item logout-item" @click="handleLogout">
        <i class="fas fa-sign-out-alt"></i>
        <span>退出登录</span>
      </div>
    </nav>
  </div>
</template>

<script setup lang="ts">
import { reactive } from 'vue'
import pitaya from '@/assets/img/pitaya.png'
import { useRouter } from 'vue-router'
import { useAdminStore } from '@/stores/adminStore'
import { ElMessageBox } from 'element-plus'
const router = useRouter()
// 管理员信息
const adminInfo = reactive({
  name: '系统管理员',
  role: '超级管理员',
  avatar: pitaya
})
const adminStore=useAdminStore()
// 退出登录处理
const handleLogout = async () => {
  // const confirmLogout = confirm('确定要退出登录吗？')
  await ElMessageBox.confirm('确定要退出登录吗？', '提示', {
      type: 'warning'
    })
  
    // 清除管理员登录状态
    localStorage.removeItem('adminToken')
    localStorage.removeItem('adminInfo')
    sessionStorage.removeItem('adminAuth')
    
    // 使用 replace 方法跳转，防止返回
    router.replace('/')
    adminStore.clearAdmin()
    // 可选：清除路由历史，确保无法返回
    if (window.history && window.history.pushState) {
      window.history.pushState(null, '', '/')
      window.history.replaceState(null, '', '/')
    }
  
}
</script>

<style scoped>
.admin-sidebar {
  width: 260px;
  background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
  color: white;
  height: 100vh;
  position: fixed;
  left: 0;
  top: 0;
  padding: 20px 0;
}

.admin-info {
  display: flex;
  align-items: center;
  padding: 0 20px 30px;
  border-bottom: 1px solid rgba(255, 255, 255, 0.1);
  margin-bottom: 20px;
}

.admin-avatar {
  width: 50px;
  height: 50px;
  border-radius: 50%;
  overflow: hidden;
  margin-right: 15px;
  border: 3px solid rgba(255, 255, 255, 0.2);
}

.admin-avatar img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.admin-details h3 {
  margin: 0 0 5px 0;
  font-size: 16px;
  font-weight: 600;
}

.admin-details p {
  margin: 0;
  font-size: 12px;
  opacity: 0.8;
}

.sidebar-nav {
  display: flex;
  flex-direction: column;
}

.nav-item {
  display: flex;
  align-items: center;
  padding: 15px 25px;
  color: rgba(255, 255, 255, 0.8);
  text-decoration: none;
  transition: all 0.3s ease;
  border-left: 4px solid transparent;
  cursor: pointer;
}

.nav-item:hover {
  background: rgba(255, 255, 255, 0.1);
  color: white;
}

.nav-item.active {
  background: rgba(255, 255, 255, 0.15);
  color: white;
  border-left-color: #4dabf7;
}

.nav-item i {
  width: 20px;
  margin-right: 12px;
  font-size: 16px;
}

.nav-item span {
  font-size: 14px;
  font-weight: 500;
}
</style>