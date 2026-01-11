<template>
  <div class="login-container">
    <!-- 流动光球背景 -->
    <div class="floating-balls">
      <div v-for="n in 15" :key="n" :class="`ball ball-${n}`"></div>
    </div>
    
    <GoWelcome/>
    <div class="login-wrapper">
      <div class="login-card">
        <!-- 左侧图片区域 -->
        <div class="image-section">
          <div class="image-overlay">
            <h2>新鲜水果 直达餐桌</h2>
            <p>全国优质水果供应商，源头直采，新鲜送达</p>
          </div>
        </div>

        <!-- 右侧表单区域 -->
        <div class="form-section">
          <!-- Logo区域 -->
          <div class="logo-section">
            <h1>水果驿站</h1>
            <p class="subtitle">用户登录</p>
          </div>

          <!-- 登录表单 -->
          <form @submit.prevent="handleLogin" class="login-form">
            <!-- 用户名输入 -->
            <div class="form-group">
              <label for="username">
                <span class="iconfont icon-user"></span>
                用户名/手机号
              </label>
              <input
                id="username"
                v-model="formData.username"
                type="text"
                placeholder="请输入用户名或手机号"
                required
                class="form-input"
              />
            </div>

            <!-- 密码输入 -->
            <div class="form-group">
              <label for="password">
                <span class="iconfont icon-lock"></span>
                密码
              </label>
              <div class="password-wrapper">
                <input
                  id="password"
                  v-model="formData.password"
                  :type="passwordVisible ? 'text' : 'password'"
                  placeholder="请输入密码"
                  required
                  class="form-input"
                />
                <button 
                  type="button" 
                  class="password-toggle"
                  @click="togglePasswordVisibility"
                >
                  <span class="iconfont" :class="passwordVisible ? 'icon-icon-test' : 'icon-icon-test1'"></span>
                </button>
              </div>
            </div>

            <!-- 记住我选项 -->
            <div class="remember-me">
              <label class="checkbox-label">
                <input type="checkbox" v-model="rememberMe" />
                <span class="checkbox-custom"></span>
                记住我
              </label>
              <a href="#" class="forgot-password" @click.prevent="$router.push('/reset-password')">
                忘记密码？
              </a>
            </div>

            <!-- 登录按钮 -->
            <button 
              type="submit" 
              class="login-btn" 
              :disabled="loading"
            >
              <span v-if="loading" class="loading-spinner"></span>
              <span>{{ loading ? '登录中...' : '立即登录' }}</span>
            </button>
          </form>

          <!-- 注册提示 -->
          <div class="register-hint">
            <p>还没有账号？</p>
            <router-link to="/register" class="register-link">
              立即注册 →
            </router-link>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive } from 'vue'
import { useRouter } from 'vue-router'
import { useAuthStore } from '@/stores/authStore'
import GoWelcome from '@/components/common/GoWelcome.vue'
import type GoWelcomeVue from '@/components/common/GoWelcome.vue'

const router = useRouter()
const authStore = useAuthStore()

// 表单数据
const formData = reactive({
  username: '',
  password: ''
})

// 状态管理
const loading = ref(false)
const rememberMe = ref(false)
const passwordVisible = ref(false)

// 切换密码可见性
const togglePasswordVisibility = () => {
  passwordVisible.value = !passwordVisible.value
}

const handleLogin = async () => {
  if (!formData.username || !formData.password) {
    alert('请填写用户名和密码')
    return
  }

  loading.value = true

  try {
    const loginData = {
      account: formData.username,
      password: formData.password
    }

    const result = await authStore.login(loginData)
    
    if (result.success) {
      console.log('用户登录成功:', result.data)
      const redirect = router.currentRoute.value.query.redirect as string
      router.push(redirect || '/home')
    } else {
      alert(`登录失败: ${result.msg}`)
    }
  } catch (error: any) {
    console.error('登录失败:', error)
    alert(`登录失败: ${error.message || '请稍后重试'}`)
  } finally {
    loading.value = false
  }
}

// 找回密码处理
const handleForgotPassword = () => {
  alert('找回密码功能开发中...')
}
</script>

<style scoped>
  @import '@/assets/css/bgball.css';
.login-container {
  min-height: 100vh;
  display: flex;
  justify-content: center;
  align-items: center;
  background: linear-gradient(135deg, #faf8f5 0%, #c3e2d7 100%);
  padding: 20px;
  position: relative;
  overflow: hidden;
}

.login-wrapper {
  width: 100%;
  max-width: 900px;
  z-index: 1;
  position: relative;
}

.login-card {
  display: flex;
  background: white;
  border-radius: 20px;
  box-shadow: 0 10px 40px rgba(0, 0, 0, 0.1);
  overflow: hidden;
  animation: fadeIn 0.6s ease-out;
  min-height: 600px;
  position: relative;
}

@keyframes fadeIn {
  from {
    opacity: 0;
    transform: translateY(20px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

/* 左侧图片区域 */
.image-section {
  flex: 1;
  background: linear-gradient(rgba(0, 0, 0, 0.3), rgba(0, 0, 0, 0.5)),
              url('https://images.unsplash.com/photo-1610832958506-aa56368176cf?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80') center/cover no-repeat;
  position: relative;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 40px;
}

.image-overlay {
  color: white;
  text-align: center;
  max-width: 80%;
}

.image-overlay h2 {
  font-size: 32px;
  font-weight: 600;
  margin-bottom: 20px;
  text-shadow: 0 2px 4px rgba(0, 0, 0, 0.3);
}

.image-overlay p {
  font-size: 16px;
  line-height: 1.6;
  margin-bottom: 30px;
  opacity: 0.9;
}

/* 右侧表单区域 */
.form-section {
  flex: 1;
  padding: 40px 50px;
  display: flex;
  flex-direction: column;
  justify-content: center;
}

/* Logo区域 */
.logo-section {
  text-align: center;
  margin-bottom: 40px;
}

.subtitle {
  font-size: 16px;
  color: #666;
  font-weight: 400;
}

/* 表单区域 */
.login-form {
  margin-bottom: 30px;
}

.form-group {
  margin-bottom: 24px;
}

.form-group label {
  display: flex;
  align-items: center;
  gap: 8px;
  color: #555;
  font-size: 14px;
  margin-bottom: 8px;
  font-weight: 500;
}

.form-group label .iconfont {
  color: #4CAF50;
  font-size: 16px;
}

.form-input {
  width: 100%;
  padding: 14px 16px;
  border: 2px solid #e0e0e0;
  border-radius: 10px;
  font-size: 15px;
  transition: all 0.3s ease;
  background: #f8f9fa;
}

.form-input:focus {
  outline: none;
  border-color: #4CAF50;
  background: white;
  box-shadow: 0 0 0 3px rgba(76, 175, 80, 0.1);
}

.password-wrapper {
  position: relative;
}

.password-toggle {
  position: absolute;
  right: 12px;
  top: 50%;
  transform: translateY(-50%);
  background: none;
  border: none;
  color: #4CAF50 ;
  cursor: pointer;
  padding: 4px;
  display: flex;
  align-items: center;
  justify-content: center;
}

.password-toggle:hover {
  color: #4CAF50;
}

/* 记住我 & 忘记密码 */
.remember-me {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 30px;
}

.checkbox-label {
  display: flex;
  align-items: center;
  gap: 8px;
  color: #666;
  font-size: 14px;
  cursor: pointer;
}

.checkbox-label input {
  display: none;
}

.checkbox-custom {
  width: 18px;
  height: 18px;
  border: 2px solid #ddd;
  border-radius: 4px;
  display: inline-block;
  position: relative;
  transition: all 0.3s ease;
}

.checkbox-label input:checked + .checkbox-custom {
  background: #4CAF50;
  border-color: #4CAF50;
}

.checkbox-label input:checked + .checkbox-custom::after {
  content: '✓';
  position: absolute;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
  color: white;
  font-size: 12px;
}

.forgot-password {
  color: #4CAF50;
  text-decoration: none;
  font-size: 14px;
  transition: color 0.3s ease;
}

.forgot-password:hover {
  color: #45a049;
  text-decoration: underline;
}

/* 登录按钮 */
.login-btn {
  width: 100%;
  padding: 16px;
  background: linear-gradient(135deg, #5eb69c 0%, #34AD54 100%);
  color: white;
  border: none;
  border-radius: 10px;
  font-size: 16px;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s ease;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 10px;
  margin-bottom: 20px;
}

.login-btn:hover:not(:disabled) {
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(76, 175, 80, 0.3);
}

.login-btn:disabled {
  opacity: 0.6;
  cursor: not-allowed;
}

.loading-spinner {
  width: 18px;
  height: 18px;
  border: 2px solid rgba(255, 255, 255, 0.3);
  border-radius: 50%;
  border-top-color: white;
  animation: spin 0.8s linear infinite;
}
/* 去除浏览器默认切换密码显示图标 */
.password-wrapper input[type="password"]::-ms-reveal,
.password-wrapper input[type="password"]::-ms-clear,
.password-wrapper input[type="password"]::-webkit-credentials-auto-fill-button,
.password-wrapper input[type="password"]::-webkit-caps-lock-indicator,
.password-wrapper input[type="password"]::-webkit-reveal-password-icon {
  display: none !important;
}
@keyframes spin {
  to {
    transform: rotate(360deg);
  }
}

/* 注册提示 */
.register-hint {
  text-align: center;
  padding-top: 20px;
  border-top: 1px solid #eee;
}

.register-hint p {
  color: #666;
  font-size: 14px;
}

.register-link {
  color: #4CAF50;
  text-decoration: none;
  font-weight: 600;
  font-size: 15px;
  transition: color 0.3s ease;
}

.register-link:hover {
  color: #45a049;
}

/* 响应式设计 - 手机端 */
@media (max-width: 768px) {
  .login-card {
    flex-direction: column;
    min-height: auto;
  }
  
  .image-section {
    display: none;
  }
  
  .form-section {
    padding: 30px 25px;
  }
  
  .login-wrapper {
    max-width: 100%;
  }
  
  /* 手机端调整光球效果 */
  .floating-balls {
    display: none; /* 手机端隐藏光球以提高性能 */
  }
}

/* 中等屏幕调整 */
@media (min-width: 769px) and (max-width: 1024px) {
  .login-wrapper {
    max-width: 800px;
  }
  
  .form-section {
    padding: 40px 30px;
  }
  
  .image-overlay h2 {
    font-size: 28px;
  }
  
  .image-overlay p {
    font-size: 14px;
  }
  
  /* 中等屏幕调整光球大小和速度 */
  .ball {
    animation-duration: 10s;
    filter: blur(12px) brightness(1.05);
  }
  
  .ball-1, .ball-3, .ball-6, .ball-10, .ball-14, .ball-15 {
    animation: float 10s infinite ease-in-out, pulse 5s infinite ease-in-out;
  }
}

/* 大屏幕优化 */
@media (min-width: 1025px) {
  .login-card {
    min-height: 650px;
  }
  
  .image-section {
    padding: 60px;
  }
  
  .image-overlay h2 {
    font-size: 36px;
  }
  
  .form-section {
    padding: 50px;
  }
}
</style>