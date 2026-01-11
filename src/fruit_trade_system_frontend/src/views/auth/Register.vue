<template>
  <div class="register-container">
    <div class="floating-balls">
      <div v-for="n in 15" :key="n" :class="`ball ball-${n}`"></div>
    </div>
    <GoWelcome/>
    <div class="register-wrapper">
      <div class="register-card">
        <!-- 标题区域 -->
        <div class="header-section">
          <h1>注册账户</h1>
          <p class="subtitle">加入水果驿站，开启新鲜水果交易之旅</p>
        </div>

        <!-- 两列表单布局 -->
        <div class="form-grid">
          <form @submit.prevent="handleRegister" class="register-form">
            <!-- 左列表单 -->
            <div class="form-column left-column">
              <h2 class="form-title">账户信息</h2>
              
              <!-- 用户名 -->
              <div class="form-group">
                <label for="username">
                  <span class="iconfont icon-user"></span>
                  用户名
                </label>
                <input
                  id="username"
                  v-model="formData.username"
                  @blur="validateField('username')"
                  type="text"
                  placeholder="3-20位字母、数字、下划线"
                  :class="{ error: errors.username }"
                />
                <span class="error-msg">{{ errors.username }}</span>
              </div>

              <!-- 邮箱 -->
              <div class="form-group">
                <label for="email">
                  <span class="iconfont icon-email"></span>
                  邮箱地址
                </label>
                <input
                  id="email"
                  v-model="formData.email"
                  @blur="validateField('email')"
                  type="email"
                  placeholder="请输入常用邮箱"
                  :class="{ error: errors.email }"
                />
                <span class="error-msg">{{ errors.email }}</span>
              </div>

              <!-- 手机号 -->
              <div class="form-group">
                <label for="phone">
                  <span class="iconfont icon-phone"></span>
                  手机号码
                </label>
                <input
                  id="phone"
                  v-model="formData.phone"
                  @blur="validateField('phone')"
                  type="tel"
                  placeholder="11位手机号码"
                  :class="{ error: errors.phone }"
                />
                <span class="error-msg">{{ errors.phone }}</span>
              </div>

              <!-- 验证码 -->
              <div class="form-group">
                <label for="code">
                  <span class="iconfont icon-code"></span>
                  短信验证码
                </label>
                <div class="code-wrapper">
                  <input
                    id="code"
                    v-model="formData.code"
                    @blur="validateField('code')"
                    type="text"
                    placeholder="6位验证码"
                    :class="{ error: errors.code }"
                  />
                  <button
                    @click="sendSmsCode"
                    :disabled="isCounting || !formData.phone || errors.phone !== ''"
                    class="send-code-btn"
                  >
                    {{ countdown > 0 ? `${countdown}s` : '获取验证码' }}
                  </button>
                </div>
                <span class="error-msg">{{ errors.code }}</span>
              </div>
            </div>

            <!-- 右列表单 -->
            <div class="form-column right-column">
              <h2 class="form-title">安全设置</h2>
              
              <!-- 密码 -->
              <div class="form-group">
                <label for="password">
                  <span class="iconfont icon-lock"></span>
                  设置密码
                </label>
                <div class="password-wrapper">
                  <input
                    id="password"
                    v-model="formData.password"
                    @blur="validateField('password')"
                    type="password"
                    placeholder="8-20位，包含字母和数字"
                    :class="{ error: errors.password }"
                  />
                  <button 
                    type="button" 
                    class="password-toggle"
                    @click="togglePasswordVisibility('password')"
                  >
                    <span class="iconfont" :class="passwordVisible ? 'icon-eye-open' : 'icon-eye-close'"></span>
                  </button>
                </div>
                <span class="error-msg">{{ errors.password }}</span>
                <div class="password-strength">
                  <div class="strength-bar" :class="passwordStrength"></div>
                  <span class="strength-text">{{ strengthText }}</span>
                </div>
              </div>

              <!-- 确认密码 -->
              <div class="form-group">
                <label for="confirmPassword">
                  <span class="iconfont icon-lock-check"></span>
                  确认密码
                </label>
                <div class="password-wrapper">
                  <input
                    id="confirmPassword"
                    v-model="formData.confirmPassword"
                    @blur="validateField('confirmPassword')"
                    type="password"
                    placeholder="请再次输入密码"
                    :class="{ error: errors.confirmPassword }"
                  />
                  <button 
                    type="button" 
                    class="password-toggle"
                    @click="togglePasswordVisibility('confirmPassword')"
                  >
                    <span class="iconfont" :class="confirmPasswordVisible ? 'icon-eye-open' : 'icon-eye-close'"></span>
                  </button>
                </div>
                <span class="error-msg">{{ errors.confirmPassword }}</span>
              </div>

              <!-- 协议同意 -->
              <div class="form-group agreement">
                <label class="checkbox-label">
                  <input 
                    v-model="agreement" 
                    type="checkbox"
                  />
                  <span class="checkmark"></span>
                  我已阅读并同意
                  <a href="#" class="agreement-link">《用户服务协议》</a>
                </label>
              </div>

              <!-- 提交按钮 -->
              <button 
                type="submit" 
                class="submit-btn" 
                :disabled="loading || !isFormValid"
              >
                <span v-if="loading" class="loading-spinner"></span>
                <span>{{ loading ? '注册中...' : '立即注册' }}</span>
              </button>

              <!-- 安全提示 -->
              <div class="security-tips">
                <h3><span class="iconfont icon-shield"></span> 安全提示</h3>
                <ul>
                  <li>请设置强密码，包含字母、数字和特殊字符</li>
                  <li>不要将密码透露给他人</li>
                  <li>定期更换密码以确保账户安全</li>
                </ul>
              </div>
            </div>
          </form>
        </div>

        <!-- 底部链接 -->
        <div class="bottom-links">
          <p>已有账号？<router-link to="/login" class="login-link">立即登录</router-link></p>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, computed, onMounted, watch } from 'vue'
import { useRouter } from 'vue-router'
import { useAuthStore } from '../../stores/authStore'
import { authApi } from '../../apis/auth'
import GoWelcome from '@/components/common/GoWelcome.vue'
import type GoWelcomeVue from '@/components/common/GoWelcome.vue'
const router = useRouter()
const userStore = useAuthStore()

// 表单数据
const formData = reactive({
  username: '',
  email: '',
  phone: '',
  code: '',
  password: '',
  confirmPassword: ''
})

// 错误信息
const errors = reactive({
  username: '',
  email: '',
  phone: '',
  code: '',
  password: '',
  confirmPassword: ''
})

// 状态管理
const loading = ref(false)
const agreement = ref(false)
const countdown = ref(0)
const passwordVisible = ref(false)
const confirmPasswordVisible = ref(false)

// 计算属性
const isCounting = computed(() => countdown.value > 0)
const isFormValid = computed(() => {
  return Object.values(errors).every(error => !error) && 
         Object.values(formData).every(value => value) && 
         agreement.value
})

// 密码强度计算
const passwordStrength = computed(() => {
  const password = formData.password
  if (!password) return 'empty'
  
  let strength = 0
  if (password.length >= 8) strength++
  if (/[a-z]/.test(password)) strength++
  if (/[A-Z]/.test(password)) strength++
  if (/\d/.test(password)) strength++
  if (/[^A-Za-z0-9]/.test(password)) strength++
  
  if (strength < 2) return 'weak'
  if (strength < 4) return 'medium'
  return 'strong'
})

const strengthText = computed(() => {
  switch (passwordStrength.value) {
    case 'weak': return '密码强度：弱'
    case 'medium': return '密码强度：中'
    case 'strong': return '密码强度：强'
    default: return ''
  }
})

// 验证规则
const validationRules = {
  username: {
    test: (value: string) => /^[a-zA-Z0-9_]{3,20}$/.test(value),
    message: '用户名必须是3-20位字母、数字或下划线'
  },
  email: {
    test: (value: string) => /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(value),
    message: '邮箱格式不正确'
  },
  phone: {
    test: (value: string) => /^1[3-9]\d{9}$/.test(value),
    message: '手机号格式不正确'
  },
  code: {
    test: (value: string) => /^\d{6}$/.test(value),
    message: '验证码必须是6位数字'
  },
  password: {
    test: (value: string) => /^(?=.*[A-Za-z])(?=.*\d).{8,20}$/.test(value),
    message: '密码必须包含字母和数字，长度8-20位'
  },
  confirmPassword: {
    test: (value: string) => value === formData.password,
    message: '两次输入的密码不一致'
  }
}

// 字段验证
const validateField = (fieldName: keyof typeof formData) => {
  const value = formData[fieldName]
  const rule = validationRules[fieldName]
  
  if (!value) {
    errors[fieldName] = '此字段不能为空'
  } else if (!rule.test(value)) {
    errors[fieldName] = rule.message
  } else {
    errors[fieldName] = ''
  }
}

// 切换密码可见性
const togglePasswordVisibility = (type: 'password' | 'confirmPassword') => {
  if (type === 'password') {
    passwordVisible.value = !passwordVisible.value
  } else {
    confirmPasswordVisible.value = !confirmPasswordVisible.value
  }
}

// 监听密码变化，更新输入类型
watch(passwordVisible, (newVal) => {
  const passwordInput = document.getElementById('password') as HTMLInputElement
  if (passwordInput) {
    passwordInput.type = newVal ? 'text' : 'password'
  }
})

watch(confirmPasswordVisible, (newVal) => {
  const confirmInput = document.getElementById('confirmPassword') as HTMLInputElement
  if (confirmInput) {
    confirmInput.type = newVal ? 'text' : 'password'
  }
})

// 发送短信验证码
const sendSmsCode = async () => {
  validateField('phone')
  if (errors.phone || !formData.phone) {
    return
  }

  try {
    console.log('开始发送验证码，手机号:', formData.phone)
    
    // 开始倒计时
    countdown.value = 60
    const timer = setInterval(() => {
      countdown.value--
      if (countdown.value <= 0) {
        clearInterval(timer)
      }
    }, 1000)

    const response = await authApi.sendSmsCode(formData.phone)
    console.log('验证码发送响应:', response)
    
    if (response.code === 1) {
      console.log('验证码发送成功')
      alert('验证码发送成功，请查看手机')
    } else {
      console.error('验证码发送失败:', response.message)
      alert(`验证码发送失败: ${response.message}`)
    }
  } catch (error: any) {
    console.error('发送验证码请求失败:', error)
    const message = error.response?.data?.message || '发送验证码失败'
    alert(`发送验证码失败: ${message}`)
    
    countdown.value = 0
  }
}

// 注册处理
const handleRegister = async () => {
  Object.keys(formData).forEach(field => {
    validateField(field as keyof typeof formData)
  })

  if (!isFormValid.value) {
    console.log('表单验证失败:', errors)
    alert('请填写完整的注册信息')
    return
  }

  if (!agreement.value) {
    alert('请同意用户服务协议')
    return
  }

  loading.value = true

  try {
    console.log('开始注册，提交数据:', formData)

    const result = await userStore.register(formData)
    
    console.log('注册结果:', result)

    if (result.success) {
      console.log('注册成功，用户信息:', result.data)
      alert('注册成功！')
      router.push('/login')
    } else {
      console.error('注册失败:', result.msg)
      alert(`注册失败: ${result.msg}`)
    }
  } catch (error: any) {
    console.error('注册过程出错:', error)
    const message = error.response?.data?.msg || '注册失败，请稍后重试'
    alert(`注册失败: ${message}`)
  } finally {
    loading.value = false
  }
}

// 组件挂载时初始化
onMounted(() => {
  console.log('注册页面初始化完成')
})
</script>

<style scoped>
  @import '@/assets/css/bgball.css';
.register-container {
  min-height: 100vh;
  display: flex;
  justify-content: center;
  align-items: center;
  background: linear-gradient(135deg, #faf8f5 0%, #c3e2d7 100%);
  padding: 40px 20px;
  position: relative;
}

.register-wrapper {
  width: 800px;
  max-width: 1000px;
  z-index: 1;
}

.register-card {
  background: white;
  border-radius: 20px;
  box-shadow: 0 15px 50px rgba(0, 0, 0, 0.1);
  overflow: hidden;
  animation: fadeIn 0.6s ease-out;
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

/* 标题区域 */
.header-section {
  text-align: center;
  padding: 40px 30px 30px;
  background: linear-gradient(135deg, #5eb69c 0%, #34AD54 100%);
  color: white;
}


.header-section h1 {
  font-size: 28px;
  font-weight: 600;
  margin-bottom: 10px;
}

.subtitle {
  font-size: 16px;
  opacity: 0.9;
  font-weight: 300;
}

/* 两列表单布局 */
.form-grid {
  padding: 40px;
}

.register-form {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 50px;
}

.form-column {
  display: flex;
  flex-direction: column;
}

.form-title {
  font-size: 20px;
  font-weight: 600;
  color: #333;
  margin-bottom: 30px;
  padding-bottom: 15px;
  border-bottom: 2px solid #4CAF50;
}

.left-column .form-title {
  color: #4CAF50;
}

.right-column .form-title {
  color: #2196F3;
}

/* 表单组样式 */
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

.right-column .form-group label .iconfont {
  color: #2196F3;
}

.form-group input {
  width: 100%;
  padding: 14px 16px;
  border: 2px solid #e0e0e0;
  border-radius: 10px;
  font-size: 15px;
  transition: all 0.3s ease;
  background: #f8f9fa;
}

.form-group input:focus {
  outline: none;
  border-color: #4CAF50;
  background: white;
  box-shadow: 0 0 0 3px rgba(76, 175, 80, 0.1);
}

.right-column .form-group input:focus {
  border-color: #2196F3;
  box-shadow: 0 0 0 3px rgba(33, 150, 243, 0.1);
}

.form-group input.error {
  border-color: #f44336;
  background: #ffebee;
}

.error-msg {
  color: #f44336;
  font-size: 13px;
  margin-top: 5px;
  min-height: 20px;
  display: block;
}

.hint {
  color: #666;
  font-size: 12px;
  margin-top: 4px;
  opacity: 0.7;
}

/* 验证码输入框 */
.code-wrapper {
  display: flex;
  gap: 10px;
}

.code-wrapper input {
  flex: 1;
}

.send-code-btn {
  padding: 0 16px;
  background: linear-gradient(135deg, #4CAF50 0%, #45a049 100%);
  color: white;
  border: none;
  border-radius: 8px;
  font-size: 14px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.3s ease;
  min-width: 120px;
  white-space: nowrap;
}

.send-code-btn:hover:not(:disabled) {
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(76, 175, 80, 0.3);
}

.send-code-btn:disabled {
  background: #bdc3c7;
  cursor: not-allowed;
  transform: none;
  box-shadow: none;
}

/* 密码输入框 */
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
  color: #777;
  cursor: pointer;
  padding: 4px;
  display: flex;
  align-items: center;
  justify-content: center;
}

.password-toggle:hover {
  color: #4CAF50;
}

.password-strength {
  margin-top: 10px;
}

.strength-bar {
  height: 6px;
  border-radius: 3px;
  margin-bottom: 4px;
  transition: all 0.3s ease;
}

.strength-bar.empty {
  width: 0%;
  background: #e0e0e0;
}

.strength-bar.weak {
  width: 30%;
  background: #f44336;
}

.strength-bar.medium {
  width: 60%;
  background: #ff9800;
}

.strength-bar.strong {
  width: 100%;
  background: #4CAF50;
}

.strength-text {
  font-size: 12px;
  color: #666;
}

/* 协议同意 */
.agreement {
  margin: 30px 0;
}

.checkbox-label {
  display: flex;
  align-items: center;
  gap: 10px;
  color: #666;
  font-size: 14px;
  cursor: pointer;
}

.checkbox-label input {
  display: none;
}

.checkmark {
  width: 20px;
  height: 20px;
  border: 2px solid #ddd;
  border-radius: 4px;
  display: inline-block;
  position: relative;
  transition: all 0.3s ease;
  flex-shrink: 0;
}

.checkbox-label:hover input ~ .checkmark {
  border-color: #4CAF50;
}

.checkbox-label input:checked ~ .checkmark {
  background: #4CAF50;
  border-color: #4CAF50;
}

.checkmark:after {
  content: "";
  position: absolute;
  display: none;
}

.checkbox-label input:checked ~ .checkmark:after {
  display: block;
}

.checkbox-label .checkmark:after {
  left: 6px;
  top: 2px;
  width: 5px;
  height: 10px;
  border: solid white;
  border-width: 0 2px 2px 0;
  transform: rotate(45deg);
}

.agreement-link {
  color: #4CAF50;
  text-decoration: none;
  transition: color 0.3s ease;
}

.agreement-link:hover {
  color: #45a049;
  text-decoration: underline;
}

/* 提交按钮 */
.submit-btn {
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
  margin-top: 20px;
}

.submit-btn:hover:not(:disabled) {
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(76, 175, 80, 0.3);
}

.submit-btn:disabled {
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

@keyframes spin {
  to {
    transform: rotate(360deg);
  }
}

/* 安全提示 */
.security-tips {
  margin-top: 40px;
  padding: 20px;
  background: #f8f9fa;
  border-radius: 10px;
}

.security-tips h3 {
  display: flex;
  align-items: center;
  gap: 8px;
  color: #333;
  font-size: 16px;
  margin-bottom: 12px;
  font-weight: 600;
}

.security-tips h3 .iconfont {
  color: #4CAF50;
}

.security-tips ul {
  list-style: none;
  padding-left: 0;
  margin: 0;
}

.security-tips li {
  color: #666;
  font-size: 13px;
  line-height: 1.6;
  margin-bottom: 6px;
  position: relative;
  padding-left: 15px;
}

.security-tips li:before {
  content: "•";
  color: #4CAF50;
  position: absolute;
  left: 0;
}

/* 底部链接 */
.bottom-links {
  text-align: center;
  padding: 30px;
  border-top: 1px solid #eee;
  background: #f9f9f9;
}

.bottom-links p {
  margin-bottom: 10px;
  color: #666;
  font-size: 14px;
}

.login-link {
  color: #4CAF50;
  text-decoration: none;
  font-weight: 600;
  transition: color 0.3s ease;
}

.login-link:hover {
  color: #45a049;
  text-decoration: underline;
}

.copyright {
  font-size: 12px;
  color: #999;
  margin-top: 20px;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .register-form {
    grid-template-columns: 1fr; /* 移动端变为单列 */
    gap: 30px;
  }
  
  .form-grid {
    padding: 30px 20px;
  }
  
  .header-section {
    padding: 30px 20px 20px;
  }
  
  .header-section h1 {
    font-size: 24px;
  }
  
  .form-title {
    font-size: 18px;
  }
  
  .code-wrapper {
    flex-direction: column;
  }
  
  .send-code-btn {
    min-width: auto;
    padding: 12px;
  }
  
  .security-tips {
    margin-top: 30px;
  }
}

/* 小屏幕调整 */
@media (max-width: 480px) {
  .register-container {
    padding: 20px 10px;
  }
  
  .register-card {
    border-radius: 15px;
  }
  
  .header-section h1 {
    font-size: 22px;
  }
  
  .subtitle {
    font-size: 14px;
  }
}

/* 大屏幕优化 */
@media (min-width: 1200px) {
  .register-wrapper {
    max-width: 1100px;
  }
  
  .form-grid {
    padding: 50px;
  }
  
  .register-form {
    gap: 60px;
  }
}
</style>