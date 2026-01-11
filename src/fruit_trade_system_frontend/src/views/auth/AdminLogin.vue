<template>
  <div class="admin-login-container">
    <div class="login-wrapper">
      <!-- 左侧图片区域 -->
      <div class="login-left">
        <div class="image-container">
          <!-- 管理相关的SVG插图 -->
          <svg class="admin-illustration" viewBox="0 0 400 300" fill="none" xmlns="http://www.w3.org/2000/svg">
            <rect width="400" height="300" fill="url(#gradient)" />
            <path d="M80 120L120 80L160 140L240 60L320 140L280 180H120L80 120Z" fill="white" fill-opacity="0.9"/>
            <circle cx="200" cy="100" r="40" fill="#1890FF" fill-opacity="0.8"/>
            <path d="M200 140C222.091 140 240 122.091 240 100C240 77.9086 222.091 60 200 60C177.909 60 160 77.9086 160 100C160 122.091 177.909 140 200 140Z" fill="#1890FF"/>
            <path d="M180 180H220V240H180V180Z" fill="#1890FF"/>
            <rect x="170" y="240" width="60" height="20" rx="10" fill="#1890FF" fill-opacity="0.7"/>
            <rect x="90" y="200" width="40" height="60" rx="5" fill="#13C2C2" fill-opacity="0.7"/>
            <rect x="270" y="200" width="40" height="60" rx="5" fill="#13C2C2" fill-opacity="0.7"/>
            <defs>
              <linearGradient id="gradient" x1="0%" y1="0%" x2="100%" y2="100%">
                <stop offset="0%" stop-color="#1890FF" stop-opacity="0.1"/>
                <stop offset="100%" stop-color="#13C2C2" stop-opacity="0.2"/>
              </linearGradient>
            </defs>
          </svg>
          <div class="image-title">
            <h3>管理员后台系统</h3>
            <p>安全、高效、专业的管理平台</p>
          </div>
        </div>
      </div>
      
      <!-- 右侧表单区域 -->
      <div class="login-right">
        <div class="login-box">
          <div class="login-header">
            <h2>管理员登录</h2>
            <p>请输入您的账号和密码访问管理后台</p>
          </div>
          
          <el-form 
            ref="loginFormRef" 
            :model="loginForm" 
            :rules="loginRules" 
            label-width="0"
            @submit.prevent="handleLogin"
          >
            <el-form-item prop="account">
              <el-input
                v-model="loginForm.account"
                placeholder="请输入管理员账号"
                size="large"
                :prefix-icon="User"
                clearable
              />
            </el-form-item>
            
            <el-form-item prop="password">
              <el-input
                v-model="loginForm.password"
                type="password"
                placeholder="请输入密码"
                size="large"
                :prefix-icon="Lock"
                show-password
                clearable
                @keyup.enter="handleLogin"
              />
            </el-form-item>
            
            <el-form-item>
              <el-button
                type="primary"
                :loading="loading"
                @click="handleLogin"
                style="width: 100%; height: 44px; font-size: 16px;"
              >
                {{ loading ? '登录中...' : '登录' }}
              </el-button>
            </el-form-item>
          </el-form>
          
          <!-- 只在开发环境显示切换链接 -->
          <div class="login-footer" v-if="isDevelopment">
            <p>普通用户？<a :href="userLoginLink" @click.prevent="goToUserLogin">返回用户网站</a></p>
          </div>
          
          <div class="security-tips">
            <el-icon><Warning /></el-icon>
            <span>请妥善保管您的管理员账号，避免泄露</span>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, computed, onMounted } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { ElMessage } from 'element-plus'
import { User, Lock, Warning } from '@element-plus/icons-vue'
import { useAdminStore } from '@/stores/adminStore'

const router = useRouter()
const route = useRoute()
const adminStore = useAdminStore()

const loginFormRef = ref()
const loading = ref(false)

const loginForm = reactive({
  account: '',
  password: ''
})

const loginRules = {
  account: [
    { required: true, message: '请输入管理员账号', trigger: 'blur' }
  ],
  password: [
    { required: true, message: '请输入密码', trigger: 'blur' }
  ]
}

const isDevelopment = import.meta.env.DEV

const userLoginLink = computed(() => {
  return isDevelopment ? 'http://localhost:3000/#/login' : 'https://fruitrade.cn/#/login'
})

const goToUserLogin = () => {
  window.location.href = userLoginLink.value
}

const handleLogin = async () => {
  try {
    await loginFormRef.value.validate()
    loading.value = true
    
    console.log('管理员登录请求:', loginForm)
    
    const result = await adminStore.login({
      account: loginForm.account,
      password: loginForm.password
    })
    
    if (result.success) {
      ElMessage.success('管理员登录成功')
      
      // 检查是否有重定向路径
      const redirect = route.query.redirect as string
      
      if (redirect) {
        // 跳转到重定向路径
        router.push(decodeURIComponent(redirect))
      } else {
        // 默认跳转到管理员首页
        router.push('/admin')
      }
    } else {
      ElMessage.error(result.msg || '登录失败')
    }
  } catch (error) {
    console.error('登录失败:', error)
    ElMessage.error('登录失败，请稍后重试')
  } finally {
    loading.value = false
  }
}

// 如果已经登录，自动跳转到管理后台
onMounted(() => {
  const adminToken = localStorage.getItem('adminToken')
  if (adminToken && adminStore.isAdminLoggedIn) {
    const redirect = route.query.redirect as string || '/admin'
    router.push(redirect)
  }
  
  // 检查当前域名是否正确
  if (import.meta.env.PROD) {
    const isAdminDomain = window.location.hostname.includes('admin')
    if (!isAdminDomain) {
      console.warn('警告：管理员登录页面不在管理员域名')
    }
  }
})
</script>

<style scoped>
.admin-login-container {
  min-height: 100vh;
  display: flex;
  justify-content: center;
  align-items: center;
  background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
  padding: 20px;
}

.login-wrapper {
  display: flex;
  width: 100%;
  max-width: 1000px;
  min-height: 600px;
  background: white;
  border-radius: 16px;
  overflow: hidden;
  box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
}

/* 左侧图片区域 */
.login-left {
  flex: 1;
  background: linear-gradient(135deg, #1890FF 0%, #13C2C2 100%);
  display: flex;
  justify-content: center;
  align-items: center;
  padding: 40px;
  position: relative;
  overflow: hidden;
}

.login-left::before {
  content: '';
  position: absolute;
  top: -50%;
  right: -50%;
  width: 100%;
  height: 100%;
  background: rgba(255, 255, 255, 0.1);
  transform: rotate(30deg);
}

.image-container {
  position: relative;
  z-index: 2;
  text-align: center;
  color: white;
}

.admin-illustration {
  width: 100%;
  max-width: 300px;
  height: auto;
  margin-bottom: 30px;
}

.image-title h3 {
  font-size: 28px;
  font-weight: 600;
  margin-bottom: 10px;
  color: white;
}

.image-title p {
  font-size: 16px;
  opacity: 0.9;
  color: rgba(255, 255, 255, 0.9);
}

/* 右侧表单区域 */
.login-right {
  flex: 1;
  display: flex;
  justify-content: center;
  align-items: center;
  padding: 40px;
}

.login-box {
  width: 100%;
  max-width: 400px;
}

.login-header {
  text-align: center;
  margin-bottom: 40px;
}

.login-header h2 {
  font-size: 28px;
  font-weight: 600;
  color: #333;
  margin-bottom: 8px;
}

.login-header p {
  font-size: 14px;
  color: #666;
}

:deep(.el-form-item) {
  margin-bottom: 24px;
}

:deep(.el-input) {
  height: 44px;
}

:deep(.el-input__wrapper) {
  border-radius: 8px;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.05);
}

:deep(.el-input__wrapper:hover) {
  box-shadow: 0 2px 8px rgba(24, 144, 255, 0.2);
}

:deep(.el-input__wrapper.is-focus) {
  box-shadow: 0 2px 8px rgba(24, 144, 255, 0.3);
}

.login-footer {
  margin-top: 24px;
  text-align: center;
  font-size: 14px;
  color: #666;
  border-top: 1px solid #eee;
  padding-top: 20px;
}

.login-footer a {
  color: #1890FF;
  text-decoration: none;
  cursor: pointer;
  font-weight: 500;
}

.login-footer a:hover {
  text-decoration: underline;
}

.security-tips {
  margin-top: 20px;
  padding: 12px;
  background: #f6ffed;
  border: 1px solid #b7eb8f;
  border-radius: 8px;
  font-size: 12px;
  color: #52c41a;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .login-wrapper {
    flex-direction: column;
    min-height: auto;
    max-width: 400px;
  }
  
  .login-left {
    padding: 30px 20px;
    min-height: 200px;
  }
  
  .admin-illustration {
    max-width: 200px;
    margin-bottom: 20px;
  }
  
  .image-title h3 {
    font-size: 22px;
  }
  
  .login-right {
    padding: 30px 20px;
  }
}
</style>